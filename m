From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] http-parser: fix copying outputs for static build
Date: Mon, 11 Sep 2023 06:55:09 +0000
Message-ID: <254516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254516
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes derivation for http-parser in a static env to `install` the static archive to `$out/lib`, based on the [following issue](https://github.com/nodejs/http-parser/issues/310) and [non-upstreamed nix solution](https://sourcegraph.com/github.com/sourcegraph/sourcegraph@87ce692fe5a4e6a371a38f0d4295abf0b35a1376/-/blob/dev/nix/p4-fusion.nix?L16-27).

Currently, `pkgsStatic.http-parser` only results in a shared library in `$out/lib`:
```
$ nix build nixpkgs#legacyPackages.aarch64-linux.pkgsStatic.http-parser
$ ls -l ./result/lib
total 152
lrwxr-xr-x  1 root  nixbld     23  1 Jan  1970 libhttp_parser.so@ -> libhttp_parser.so.2.9.4
lrwxr-xr-x  1 root  nixbld     23  1 Jan  1970 libhttp_parser.so.2.9@ -> libhttp_parser.so.2.9.4
-r-xr-xr-x  1 root  nixbld  76584  1 Jan  1970 libhttp_parser.so.2.9.4*
```
After this change, we only have the static archive file:
```
$ nix build .#pkgsStatic.http-parser
$ ls -l ./result/lib
total 72
-r--r--r--  1 root  wheel  35448  1 Jan  1970 libhttp_parser.a
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254516
base-commit: 1426cf3d090b1de44d550087f249fd841a17172f
