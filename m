From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] python3Packages.tox: 3.27.1 -> 4.0.16
Date: Fri, 23 Dec 2022 02:39:52 +0000
Message-ID: <207364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207364
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

(Keeping this as a draft PR while waiting for feedback, because there are many changes involved here...)

Bump `tox` to new major version, bringing along updates for dependencies.

Main question: should I break into multiple PRs instead (especially for `packaging` and `virtualenv`, since they trigger many updates)? Or is using one commit per package updated enough?

Tox 4 changelog and breaking changes:
https://tox.wiki/en/latest/changelog.html#v4-0-16-2022-12-20
https://tox.wiki/en/latest/faq.html#breaking-changes-in-tox-4

Load bearing packages that trigger many updates:
https://packaging.pypa.io/en/latest/changelog.html#id1
https://virtualenv.pypa.io/en/latest/changelog.html#v20-17-1-2022-12-05

Updated packages:
https://github.com/tox-dev/py-filelock/releases/tag/3.8.2
https://github.com/chardet/chardet/releases/tag/5.1.0

New package:
https://github.com/tox-dev/pyproject-api/blob/main/docs/changelog.rst#v121---2022-12-04

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207364
base-commit: da79b45001302b3fc96e62d821844850fb38d265
