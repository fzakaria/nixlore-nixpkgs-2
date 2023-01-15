From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] gnome2: remove some packages
Date: Sun, 15 Jan 2023 04:13:11 +0000
Message-ID: <210822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210822
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- https://github.com/NixOS/nixpkgs/issues/39976
- https://github.com/NixOS/nixpkgs/issues/38506

All packages removed here are removed in debian:

| NixOS | Debian | Debian bug |
|---|---|---|
| gnome2.libgnomeprintui | libgnomeprintui | https://bugs.debian.org/708535 (fixed in May 2013) |
| gnome2.libgnomeprint | libgnomeprint | https://bugs.debian.org/707199 (fixed in May 2013) |
| gnome2.libgnomecups | libgnomecups | https://bugs.debian.org/707881 (fixed in May 2013) |
| gnome2.libgtkhtml | libgtkhtml2 | https://bugs.debian.org/582531 (fixed in May 2010) |
| gnome2.gtkhtml | gtkhtml3.14 | https://bugs.debian.org/797441 (fixed in Sep 2015) |
| gnome2.gtkhtml4 | gtkhtml4.0 | https://bugs.debian.org/797429 (fixed in Sep 2015) |
| gnome2.libgnomecanvasmm | libgnomecanvasmm2.6 | https://bugs.debian.org/895562 (fixed in Jan 2023) |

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210822
base-commit: 24b160324c498dabf0aa41d8dbf80a3231ae8c40
