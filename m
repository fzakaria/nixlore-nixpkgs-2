From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rust build-support missing arguments
Date: Wed, 14 Dec 2022 17:56:34 +0000
Message-ID: <206109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206109
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes the following error:
```
error: anonymous function at /nix/store/piy3y5z107c2gdw273dwjln79lp0137y-source/pkgs/build-support/rust/sysroot/src.nix:1:1 called without required argument 'lib'

       at /nix/store/piy3y5z107c2gdw273dwjln79lp0137y-source/pkgs/build-support/rust/build-rust-package/sysroot/default.nix:6:14:

            5| let
            6|   cargoSrc = import ../../sysroot/src.nix {
             |              ^
            7|     inherit stdenv rustPlatform buildPackages originalCargoToml;
(use '--show-trace' to show detailed location information)
```
... which can occur when a custom target is used as `hostPlatform.rustc.platform = { ... }`.
This also simplifies the tests for the feature, because the existing ones rely on a library that [does some very cursed things with cargo at build time](https://github.com/rust-osdev/bootloader/blob/669e3c031f6ee6ad0cbe3f7d09e1b62e8bc34ff1/build.rs). The TODO implies a follow-up, but because that will require rust setuphook changes I'm excluding it for now.

Also fixes a missing override from `makeRustPlatform`, and adds `lib.makeExtensible` to the output so that the hooks can be overridden.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206109
base-commit: e2b79f08bdc9de33df60edc214ddd6d6415caac5
