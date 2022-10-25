From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmp: fix cross compile
Date: Tue, 25 Oct 2022 06:52:09 +0000
Message-ID: <197674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197674
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes cross compile for openmp.

Doesn't cause any rebuilds.

Tested cross builds from x86_64-linux -> aarch64-linux on llvmPackages 10 through 14. Tested all evaluations. Tested compilation of a few dependent packages.

The following attrs are now expected to build:
```
pkgsCross.aarch64-multiplatform.llvmPackages_5.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_6.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_7.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_8.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_9.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_10.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_11.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_12.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_13.openmp
pkgsCross.aarch64-multiplatform.llvmPackages_14.openmp
```
The following attrs are expected to produce the same output as the normal native build:
```
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_5.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_6.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_7.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_8.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_9.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_10.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_11.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_12.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_13.openmp
pkgsCross.aarch64-multiplatform.buildPackages.llvmPackages_14.openmp
```
###### Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197674
base-commit: 4c249d23f193a264da3f1b7b8b5d24a55ed7afeb
