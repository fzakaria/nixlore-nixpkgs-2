From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] wine64: improve Darwin support
Date: Wed, 16 Feb 2022 03:19:44 +0000
Message-ID: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

My ultimate goal is to get Wine, MoltenVK, and DXVK working on Darwin, so I can play _Final Fantasy XIV_ using a Nix-based Wine instead of CrossOver. MoltenVK and DXVK support will be coming in subsequent PRs once #158534 lands. I have a working derivation for DXVK, but I’m waiting on that before submitting.

This change itself does a few things to improve the build situation on Darwin:

1. Marks Linux-dependent settings in `packages.nix` as such;
2. Adds libusb, which is the basis of the new joystick stuff in Wine 7.0;
3. Adds libkrb5 and libunwind because those are packaged in Nix and seemed to have been missing;
4. Fixes `winemac.drv` to build with the 10.12 SDK;
5. Disables X11 on Darwin in favor of `winemac.drv`;
6. Adds some … lovely workarounds to allow MinGW to build PE DLLs on Darwin; and
7. Fixes the build of `wine64-preload` to not link against any libraries because that breaks it at least on aarch64-darwin under Rosetta 2.

Gstreamer support is currently dependent on #160252 to fix a build issue on Darwin.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160256
base-commit: 4a219d89f95c38a0d97e0b647cbc5a8ea51f2df5
