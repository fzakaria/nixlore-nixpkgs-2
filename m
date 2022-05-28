From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/58] Fix packages broken by gcc 10->11 update
Date: Sat, 28 May 2022 19:05:48 +0000
Message-ID: <175177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175177
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Attempt to (automatically) fix all packages requiring gcc10Stdenv.

Script:
```
#!/usr/bin/env nix-shell
#!nix-shell -p jq moreutils -i bash

export PATH=/home/balsoft/.local/share/cargo/bin:"$PATH"

nixpkgs="${nixpkgs-/home/balsoft/projects/nixpkgs}"

all_packages="$nixpkgs/pkgs/top-level/all-packages.nix"

patchPackage() {
    ( set -euo pipefail
      initial="$(nix-editor $all_packages "$1")"
      new="$(printf '%s' "$initial" | cut -d' ' -f1,2) { stdenv = gcc10StdenvCompat; $(printf '%s' "$initial" | tr '\n' ' ' | cut -d' ' -f4-)"
      nix-editor "$all_packages" -v "$new" "$1" | sed '$ d' | sponge "$all_packages"
    )
}

cd "$nixpkgs"

for i in $(cat ~/oof.json | jq '.[]' -r | rev | cut -d. -f2- | rev | grep -v "\."); do
    printf "%s" "$i"
    patchPackage $i
    if ! timeout --preserve-status 5 sh -c "nix-env --option system x86_64-linux -f $nixpkgs -qaP --xml --out-path --show-trace --meta || echo 1" > /dev/null; then
        printf " : success!\n"
        git add --all
        git commit -m "$i: stdenv -> gcc10Stdenv" --no-gpg-sign
    else
        printf " : failure!\n"
        git reset --hard HEAD
    fi
done
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175177
base-commit: 956b1ccf51c255e30c35120aeaba379f1f7a6c7f
