From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Tue, 15 Mar 2022 12:25:12 +0000
Message-ID: <164260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

From the [Readme](https://github.com/Mic92/nix-ld):

Run unpatched dynamic binaries on NixOS. Precompiled binaries not built for
NixOS usually have a so called link-loader hard coded.
For example, on Linux/x86_64 this is `/lib64/ld-linux-x86-64.so.2` for glibc.
NixOS on the other hand normally has its dynamic linker in the glibc
package in the nix store and therefore cannot run those binaries.
Nix-ld provides a shim layer for these kind of binaries. It
is installed to the same location where other Linux distributions
install their link loader i.e. `/lib64/ld-linux-x86-64.so.2` and
it will then chainload the actual link loader as specified in the environment
variable `NIX_LD`. Furthermore, it also accepts a comma separated
path of library lookup paths in `NIX_LD_LIBRARY_PATH`. This environment
variable will be rewritten to `LD_LIBRARY_PATH` before passing execution
to the actual ld. This allows you to specify additional libraries that the
executable needs for execution.

This module has been tested outside of nixpkgs for ~2 years.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164260
base-commit: 19d4f7dc485f74109bd66ef74231285ff797a823
