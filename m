From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Sun, 18 Sep 2022 18:10:41 +0000
Message-ID: <191829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

First-time PR; reviewed the contribution notes on GitHub and the manual carefully but still might have missed something.

Update `cool-retro-term` from `1.1.1` to `1.2.0` primarily for the reason that `Ctrl-Space`/`^@` was not working in `1.1.1` and was fixed in the new version.  It was also necessary to update `qmltermwidget` to fix the `cool-retro-term` build.

[Release notes for `cool-retro-term`](https://github.com/Swordfish90/cool-retro-term/releases/tag/1.2.0).  `Swordfish90/qmltermwidget` does not have any release notes (just a commit is referenced in the git submodule), but the upstream `lxqt/qmltermwidget` has [release notes](https://github.com/lxqt/qtermwidget/releases) (`0.9.0` to the most recent are relevant to this update).

Testing
- `nix-build ../nixpkgs/ -A cool-retro-term.passthru.tests.test`
- Ran the newly compiled binary briefly without issue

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
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191829
base-commit: 00e30f7ae076f6d27d047895b42f133ed02f23fd
