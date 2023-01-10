From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: improve ABI name detection
Date: Tue, 10 Jan 2023 12:58:29 +0000
Message-ID: <210035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210035
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This makes `pkgsCross.ppc64.python3Packages.pip` work again.

We somewhat recently changed the PPC64 arch to be `powerpc64-unknown-linux-gnuabielfv2` with this ABI name as a way to differentiate between the ELFv1 and ELFv1 variant of PowerPC64. Python doesn't support this ABI name (which is expected), so I went and changed the mapping between nixpkgs' ABI names and Python's ABI names.

This basically use the ABI name as-is, if it is supported by Python, and will fallback to the "gnu" ABI if it is not supported.

This targets `master` as this shouldn't cause rebuilds for Tier 1, Tier 2, or Tier 3 architectures.

Pinging @NixOS/exotic-platform-maintainers and @FRidh

###### Things done

- Tested platforms (by building `python3Packages.pip`:
  - [x] x86_64-linux (cache hit)
  - [x] `pkgsCross.ppc64`
  - [x] `pkgsCross.ppc64-musl`
  - [x] `pkgsCross.raspberryPi`
  - [x] `pkgsCross.aarch64-multiplatform`
  - [x] `pkgsCross.gnu32`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - Nothing to be built.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - `pip --version` works for `gnu32` cross
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210035
base-commit: d46a8e74bcf247a63bde66647439d6d21f5c110c
