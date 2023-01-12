From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] GNOME updates
Date: Thu, 12 Jan 2023 14:00:32 +0000
Message-ID: <210357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210357
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Highlights:

- https://gitlab.gnome.org/GNOME/gnome-maps/-/commit/bec3d2f2 is not backported to gnome-43
- Vala is [starting to check](https://gitlab.gnome.org/GNOME/gnome-chess/-/merge_requests/44) the size of a given integer constants and uses the appropriate type for it

 | Bump | | | | |
|---|---|---|---|---|
| gnome-boxes: 43.1 -> 43.2 | [Diff](https://gitlab.gnome.org/GNOME/gnome-boxes/-/compare/43.1...43.2) | [NEWS](https://gitlab.gnome.org/GNOME/gnome-boxes/-/blob/43.2/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/gnome-boxes/commits/f37) | [Arch](https://github.com/archlinux/svntogit-community/commits/packages/gnome-boxes) |
| gnome-chess: 43.0 -> 43.1 | [Diff](https://gitlab.gnome.org/GNOME/gnome-chess/-/compare/43.0...43.1) | [NEWS](https://gitlab.gnome.org/GNOME/gnome-chess/-/blob/43.1/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/gnome-chess/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/gnome-chess) |
| gnome-remote-desktop: 43.2 -> 43.3 | [Diff](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/compare/43.2...43.3) |  | [Fedora](https://src.fedoraproject.org/rpms/gnome-remote-desktop/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/gnome-remote-desktop) |
 | gnome-software: 43.2 -> 43.3 | [Diff](https://gitlab.gnome.org/GNOME/gnome-software/-/compare/43.2...43.3) | [NEWS](https://gitlab.gnome.org/GNOME/gnome-software/-/blob/43.3/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/gnome-software/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/gnome-software) |
 | eog: 43.1 -> 43.2 | [Diff](https://gitlab.gnome.org/GNOME/eog/-/compare/43.1...43.2) | [NEWS](https://gitlab.gnome.org/GNOME/eog/-/blob/43.2/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/eog/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/eog) |
| gnome-maps: 43.2 -> 43.3 | [Diff](https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/v43.2...v43.3) | [NEWS](https://gitlab.gnome.org/GNOME/gnome-maps/-/blob/v43.3/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/gnome-maps/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/gnome-maps) |
| tali: 40.8 -> 40.9 | [Diff](https://gitlab.gnome.org/GNOME/tali/-/compare/40.8...40.9) | [NEWS](https://gitlab.gnome.org/GNOME/tali/-/blob/40.9/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/tali/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/tali) |
| gnome-text-editor: 43.1 -> 43.2 | [Diff](https://gitlab.gnome.org/GNOME/gnome-text-editor/-/compare/43.1...43.2) | [NEWS](https://gitlab.gnome.org/GNOME/gnome-text-editor/-/blob/43.2/NEWS) | [Fedora](https://src.fedoraproject.org/rpms/gnome-text-editor/commits/f37) | [Arch](https://github.com/archlinux/svntogit-packages/commits/packages/gnome-text-editor) |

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review pr 210357` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- gnome-text-editor
- gnome.eog
- gnome.gnome-boxes
- gnome.gnome-chess
- gnome.gnome-control-center
- gnome.gnome-maps
- gnome.gnome-remote-desktop
- gnome.gnome-software
- gnome.tali
- phosh
- phosh-mobile-settings

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210357
base-commit: 832bdf74072489b8da042f9769a0a2fac9b579c7
