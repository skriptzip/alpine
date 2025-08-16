# Pin Alpine version (override via build-arg if needed)
ARG ALPINE_TAG=3.22
FROM alpine:${ALPINE_TAG}
ARG ALPINE_TAG=3.22

LABEL org.opencontainers.image.authors="skriptzip" \
      org.opencontainers.image.title="Alpine Base" \
      org.opencontainers.image.source="https://github.com/skriptzip/alpine" \
      org.opencontainers.image.description="Minimal Alpine Linux base with tini + su-exec" \
      org.opencontainers.image.version=${ALPINE_TAG}

# Optional: switch shell for debugging
SHELL ["/bin/sh", "-exc"]

# Copy skeleton files if you want to pre-seed /etc/, /root/, etc.
COPY skel/ /

# Set default shell environment
ENV ENV="/etc/profile"

# Install tini + su-exec from Alpine main repo
RUN apk add --no-cache tini su-exec

# tini as entrypoint
ENTRYPOINT ["/sbin/tini", "--"]
