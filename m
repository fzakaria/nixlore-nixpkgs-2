From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] More efficient `formats.toml` using Rust and execline
Date: Sun, 13 Aug 2023 17:00:15 +0000
Message-ID: <248945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This improves the efficiency of `pkgs.formats.toml`:
- Faster by about 90%, from 143ms to 14ms on my machine
- Smaller closure by about 72%, from 141.5MB to 40.0MB

This is achieved by:
- Packaging and using the Rust-based [json2toml](https://crates.io/crates/json2toml) instead of the Python-based [remarshal](https://github.com/remarshal-project/remarshal)
- Using [execline](https://www.skarnet.org/software/execline) (I learned about it from @alyssais some years ago!) instead of Bash, there's really no reason we need to use bash for such a simple derivation

I'm not saying that we _should_ do it like this, but I was motivated to at least demonstrate that builds can be faster by @oxalica's comment in https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1674211230.

I measured the performance using
```
./measure.sh "$(nix-instantiate test.nix)"
```
measure.sh
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p ripgrep moreutils sta
set -euo pipefail

drv=$1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

nix-store -r "$drv" >/dev/null

for f in $(seq 10); do
    nix-store -r "$drv" --check -vvv 2>&1 | \
        rg --line-buffered \
            -e "building of '$drv!\*' from .drv file: created" \
            -e "building of '$drv!\*' from .drv file: done" \
        | ts '%.S' -i \
        | tail -1 \
        | cut -d' ' -f1 \
        >> "$tmp/times"
done

sta --transpose -n --mean --sd <"$tmp/times"
```
test.nix
```nix
with import ./. {};
(pkgs.formats.toml {}).generate "test2.toml" { }
```
## Things done
- [x] Ran `nix-build pkgs/pkgs-lib/tests` successfully on x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248945
base-commit: c4cc55d440997f46d4e1e5c3faaaaed8368dd9c7
