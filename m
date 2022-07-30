From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Sat, 30 Jul 2022 14:33:43 +0000
Message-ID: <183973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #182499

###### Description of changes

- bump version to 5.1.3 ([announcement of 5.1.2](https://kmymoney.org/2021/06/23/kmymoney-5-1-2-released.html), [announcement of 5.1.3](https://kmymoney.org/2022/07/30/kmymoney-5-1-3-released.html))
  - this includes [a fix](https://invent.kde.org/office/kmymoney/-/commit/265d4dc3d1dc8592ec1122aa04bfb7d431a43d5d) for #182499 (upstream [Bug 443208](https://bugs.kde.org/show_bug.cgi?id=443208))
- replace `weboob` with `woob` everywhere in `pkgs/applications/office/kmymoney/default.nix`
- patch the WOOB Python script already in the source tree before building (in `postPatch`) rather than after building (`in postInstall`) in the build result `$out`, as it's now embedded into a binary rather than visible in the build result as a separate file.
- remove Python 2 from dependencies, as it isn't needed anymore
- make `libpython` available to `.kmymoney-wrapped`, so that the Python interpreter now embedded in that binary can work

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
  - [x] `meta.description` according to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
  - [x] `meta.license` fits upstream license (confirmed by upstream [in their Telegram group](https://t.me/KMyMoney/10763))
  - [x] `meta.maintainers` set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183973
base-commit: 424a3ec89d09109bbf87d7a61ba3a7f679c05dc2
