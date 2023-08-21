From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] QGIS 3.28 -> QGIS 3.32.2
Date: Mon, 21 Aug 2023 16:29:31 +0000
Message-ID: <250571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250571
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables the latest versions of QGIS to build again, but with QSCIAPI scintilla bindings disabled.
For context see also https://github.com/NixOS/nixpkgs/issues/248239

## Description of changes

This PR partially addresses some of the issues described in https://github.com/NixOS/nixpkgs/issues/248239.
In particular it re-enables building the latest version of QGIS which is currently stuck behind the LTR version (3.28.x) - it should be on 3.32.2.

In order to make the build work, I fixed a few paths to PyQt dependencies and I disabled the WITH_QSCIAPI flag until such time as we can properly resolve the scintilla bindings to build.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC:

@imincik
@sikmir
@nh2
@willcohen

To test out these changes locally:

> cd nixpkgs
> nix build .#qgis  --print-out-paths
> nix build .#qgis-ltr  --print-out-paths

Launch QGIS LTR explicitly:

> qgis-ltr

Launch QGIS Latest explicitly:

> qgis-latest

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250571
base-commit: a1a55a20a6a4687bd6ec69638a27047a9ba0fbb3
