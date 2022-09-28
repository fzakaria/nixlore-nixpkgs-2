From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pysolfc: 2.6.4 -> 2.16.0
Date: Wed, 28 Sep 2022 07:00:30 +0000
Message-ID: <193284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193284
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Updates `pysolfc` from `2.6.4` to `2.16.0`. That's a good page and a half or so of release notes - see https://pysolfc.sourceforge.io/doc/news.html. The one really important part is that `2.16.0` builds on Python 3.8 and later whereas `2.6.4` does not (see #190799).
- Adds `python3Packages.pycotap` and `python3Packages.pysol_cards`, new dependencies of `pysolfc`.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Notes

The current `pysolfc` source disables tests on the grounds that there are no tests present in `pysolfc`'s source; this is no longer true, but when I tried to enable them again I ran into a whole load of GTK related nonsense that just made my head spin. Would appreciate someone else having a crack at it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193284
base-commit: d9c6fad2d0b5ea7700e9e2c4a41e3151913f89a8
