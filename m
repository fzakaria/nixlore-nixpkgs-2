From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Pantheon updates 2021-11-23
Date: Wed, 24 Nov 2021 02:33:38 +0000
Message-ID: <147216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147216
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of Pantheon 6.0.4 updates (previous one at #146574).

- If you live on stable channel, please check our [planned backport workflow for 6.0.4 and 6.1](https://github.com/NixOS/nixpkgs/pull/146574).
- For upcoming Pantheon 7, check [OS 7 project board](https://github.com/orgs/elementary/projects/94) and [Danielle's tweet](https://twitter.com/DanielFore/status/1462885304419774468) for more details.

###### Things to do

- [x] See if `switchboard-plug-security-privacy` needs `gsettings-desktop-schemas` and/or `elementary-settings-daemon` as buildInput. [[1]](https://github.com/elementary/switchboard-plug-security-privacy/blob/1cc9a222aa16aba9e682b13a31cb666717dc7590/src/Views/HouseKeepingPanel.vala#L94) [[2]](https://github.com/elementary/switchboard-plug-security-privacy/blob/1cc9a222aa16aba9e682b13a31cb666717dc7590/src/Views/HouseKeepingPanel.vala#L99), same for `onboarding`
- [x] Correctly setup the locales for `onboarding`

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
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147216
base-commit: 4ec0d5209fd24b7f02773bafd35327a56dff7668
