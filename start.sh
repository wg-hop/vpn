#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
export ANSIBLE_LOCAL_TMP="${ANSIBLE_LOCAL_TMP:-$PWD/.ansible-tmp}"
mkdir -p "$ANSIBLE_LOCAL_TMP"

echo "Плейбук: playbooks/wg-double-hop.yml"
exec ansible-playbook playbooks/wg-double-hop.yml "$@"
