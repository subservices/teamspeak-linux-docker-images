ARG VERSION
FROM teamspeaksystems/teamspeak3-server:${VERSION}

COPY defaults.sql /opt/ts3server/sql/defaults.sql

RUN --mount=type=bind,source=latest,target=/tmp/latest \
    set -eu; \
    expected="$(cat /tmp/latest)"; \
    actual="$(/opt/ts3server/ts3server --version)"; \
    printf 'Erwartet: %s\nIm Image: %s\n' "$expected" "$actual"; \
    printf '%s\n' "$actual" | tr -s '[:space:](),' '\n' | grep -Fqx -- "$expected"
