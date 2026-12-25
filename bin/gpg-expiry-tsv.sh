#!/bin/sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && quiet=1
[ "$quiet" -eq 0 ] && printf 'fingerprint\texpires\n'
grep -oE '^\+.*[A-F0-9]{16,40}' | grep -oE '[A-F0-9]{16,40}' | sort -u | while IFS= read -r fpr; do
  exp=$(gpg --with-colons --list-keys "$fpr" 2>/dev/null | awk -F: '$1=="pub"{print $7; exit}')
  printf '%s\t%s\n' "$fpr" "${exp:-unknown}"
done