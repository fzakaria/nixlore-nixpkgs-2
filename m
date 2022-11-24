From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: drop Qt5 < 5.15
Date: Thu, 24 Nov 2022 11:21:36 +0000
Message-ID: <202661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202661
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Closes #201765.

I fully intend to merge this in the coming days unless there are any major objections.

List of affected packages:
| Package | Dead upstream | Notes | Maintainer pings |
|-|-|-|-|
| `airwave` | ? | unconfirmed, can't find a way to obtain required source | @michalrus |
| `boomerang` | [very](https://github.com/BoomerangDecompiler/boomerang) || @dtzWill |
| `foxitreader` | ? | can't fetch the source, package hasn't been updated for over a year | @p-h @rhoriguchi  |
| `kexi` | [basically](https://invent.kde.org/office/kexi) || @zraexy |
| `olive-editor` | ? | upstream is [active](https://github.com/olive-editor/olive), but last numbered release in 2019 - update to unstable? | @balsoft |
| `pulseview` | ? | deadness of upstream needs confirmation | @bjornfor |
| `quiterss` | [yes](https://github.com/QuiteRSS/quiterss/commits/master) | builds on 5.15 but segfaults on startup (might be Wayland specific?) | @primeos |
| `swift-im` | [very](https://github.com/swift/swift/) || @orivej |
| `tony` | [very](https://code.soundsoftware.ac.uk/projects/tony/repository) || @orivej |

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202661
base-commit: 058ff93bb38a1174497ca8405f76166840681669
