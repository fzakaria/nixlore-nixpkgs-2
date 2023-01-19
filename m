From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zstd: fix cross-compilation on darwin
Date: Thu, 19 Jan 2023 04:08:11 +0000
Message-ID: <211515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211515
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fix `zstd` cross-compilation on darwin.
```
$ nix-build -A zstd.bin --no-out-link
( ... )
/nix/store/rlzarxzpafmlc7q6abmxmrjw9kd70nx9-zstd-1.5.2-bin

$ nix-build -A pkgsCross.aarch64-darwin.zstd.bin --no-out-link
( ... )
[ 94%] Built target zstd
[ 96%] Creating unzstd symlink
[ 98%] Creating zstdmt symlink
[100%] Creating zstdcat symlink
[100%] Built target unzstd
[100%] Built target zstdcat
[100%] Built target zstdmt
installing
/nix/store/lv85xci1wxabc0ji0cj3dx8a8sggkgl6-stdenv-darwin/setup: line 101: install_name_tool: command not found
```
There's no need for install_name_tool to patch `pzstd`, since we don't install that binary anyway when cross-compiling.

After this change, cross compilation succeeds:
```
$ nix-build -A pkgsCross.aarch64-darwin.zstd.bin --no-out-link
( ... )
/nix/store/939p55wrc7avzg9rw7lfb89bj40j1s8m-zstd-aarch64-apple-darwin-1.5.2-bin
```
And the derivation is unchanged for a normal build:
```
$ nix-build -A zstd.bin --no-out-link
/nix/store/rlzarxzpafmlc7q6abmxmrjw9kd70nx9-zstd-1.5.2-bin
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211515
base-commit: faf0031868410414c5c11bae8a374de8af2ed68b
