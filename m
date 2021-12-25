From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] KiCad: 5.1.12 -> 6.0.0; and a bunch of cleanup
Date: Sat, 25 Dec 2021 22:24:47 +0000
Message-ID: <152149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152149
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
the first new mayor version release in 3 years!

###### Things done
* update the update script to handle a stray `6.9.9` tag that was created instead of `6.99` (unstable)
* update stable from `5.1.12` to `6.0.0`
  * removed the 5.x specific build conditions
  * remove the `withOCE` option
  * add the `withPCM` option (Plugins and Content Manager) (on by default)
  * add the `withI18n` option to `kicad.base` to build i18n there (off by default)
  * use `wxGTK31-gtk3` and `wxPython_4_1`, just like `kicad-unstable`
* update unstable from `6.0.0-rc1` to `2021-12-23` (latest rev that passes tests (at the time of writing))
  * with whatever libraries are the latest on `2021-12-25`
* remove the separate `i18n` stuff from the package, update script, etc
  * this was integrated into the source for unstable a while ago, and is now also in stable
  * does this need a warning about the removed `i18n` and `withI18n` inputs to `kicad.base`?
* had some more fun with `shellcheck`, added a shebang, cleared all notes
* correct build flag handling for `withNgspice`
* clean up some old package options and removed the associated asserts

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
GitHub: https://github.com/NixOS/nixpkgs/pull/152149
base-commit: 21e1fad145989bfa7b0513dc0230212844e5b5f5
