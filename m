From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 25 Feb 2022 06:40:31 +0000
Message-ID: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, installing NixOS is rather difficult for new users, and the new experience when booting into one of the graphical ISOs is a blank GNOME or Plasma desktop with no super obvious indication of what to do next. Even though following the guide is not all that hard, I believe that integrating Calamares into the current NixOS isos would help make the installation experience better for new users.

Closes #15573
Closes #21662
Closes #100475

###### Things done

This draft PR contains 3 things:

1) Updates the calamares package to fix the functionality of multiple modules.
2) Adds a package for [calamares-nixos-extensions](https://github.com/vlinkz/calamares-nixos-extensions), which implements NixOS backend for some calamares modules
3) Adds configuration for a GNOME and Plasma5 ISOs with calamares installer

The GNOME test ISO can be downloaded here [nixos-gnome-22.05pre375061.c777cdf5c56-x86_64-linux.iso](https://releases.nixos.org/nixos/unstable/nixos-22.05pre375061.c777cdf5c56/nixos-gnome-22.05pre375061.c777cdf5c56-x86_64-linux.iso)
The Plasma5 test ISO is also available here: [nixos-plasma5-22.05pre375061.c777cdf5c56-x86_64-linux.iso](https://releases.nixos.org/nixos/unstable/nixos-22.05pre375061.c777cdf5c56/nixos-plasma5-22.05pre375061.c777cdf5c56-x86_64-linux.iso).

All feedback is appreciated!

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

# Current Issues
- ~~No way to enable unfree drivers~~
  - ~~Laptops with Broadcom wifi cards will not have it enabled after installation~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161788
base-commit: c2e533b7f6ae64a8d0d3ce3d5691585f55a5a5d1
