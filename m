From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kde/plasma5: 5.24.0 -> 5.24.3
Date: Wed, 16 Mar 2022 08:15:53 +0000
Message-ID: <164384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164384
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Now that https://github.com/NixOS/nixpkgs/pull/158716 has landed in master, here's 5.24.3 which includes four weeks of bugfixes:
- https://kde.org/announcements/plasma/5/5.24.1
- https://kde.org/announcements/plasma/5/5.24.2
- https://kde.org/announcements/plasma/5/5.24.3

A few additional changes were required:
- Renamed `plasma-phone-components` to `plasma-mobile` in line with upstream; feedback would be appreciated here as I've never renamed a package before and I'm not sure if I did it correctly!
- Added `networkmanager-qt` as a build input for `plasma-mobile`
- Updated `kde-rounded-corners` to the latest release (`v0.1.1`) to fix an error when building against KWin ≥ 5.24.2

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164384
base-commit: 9f60e300d363c73d148d50bd6191950697cff01c
