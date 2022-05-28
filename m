From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] libreoffice: add update script and 7.2.5 -> 7.3.3 take two
Date: Sat, 28 May 2022 17:02:41 +0000
Message-ID: <175160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175160
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fixes https://github.com/NixOS/nixpkgs/issues/174063.

The `7.2.5` version is already outdated and 404'ing. This pr adds the following:
- Update script with [nixt](https://github.com/nix-community/nixt/) tests to ease the update process: just run `nix-shell maintainers/scripts/update.nix --argstr package libreoffice` to update to the latest stable version from https://download.documentfoundation.org/libreoffice/stable/. Furthermore, this may even enable and trigger simple https://github.com/ryantm/nixpkgs-update package pr to proactively update to the latest stable version.
- Updates from 7.2.5 -> 7.3.3
- Minor general darwin improvements

@NixOS/darwin-maintainers: I tested this on aarch64-darwin. Could someone give this a test ride on x86_64-darwin?

One question remains:
- What is needed so that the darwin platforms and versions also show up on https://search.nixos.org/packages? How do you handle different versions for darwin vs. linux on https://search.nixos.org/packages? Do I have to give my derivation another `pname`?

Edit: Answered here https://github.com/NixOS/nixos-search/issues/485.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175160
base-commit: 8d8e031d258f0273f5624f7fc07c825c6c11d613
