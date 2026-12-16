#!/usr/bin/env bash
# Fast, deterministic local verification for elliebfit-site
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

echo "== Validating site structure and HTML pages =="
python3 scripts/validate-site.py

echo "== Checking SEO and AI-crawler contract =="
python3 docs/source/check-seo.py

echo "== Auditing navigation and draft routes =="
python3 scripts/audit-navigation.py

echo "== Building and validating the public artifact =="
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
python3 scripts/build-public-site.py --output "$tmp/site"

echo "== Checking git diff formatting =="
git diff --check

echo "== Verification passed =="
