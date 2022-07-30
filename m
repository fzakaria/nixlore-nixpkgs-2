From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Sat, 30 Jul 2022 10:44:13 +0000
Message-ID: <183949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Reintroduces the built-in `./INSTALL` instead of a manual reimplementation. #66404 moved to the latter, citing purity issues on Darwin; however, those are easily remedied. Doing the former, but properly, making use of the facilities upstream specifically provides for packagers, fixes several annoying inconsistencies with a “vanilla” (“clone repo, run script”) install:

* hardcoded `/usr/local/plan9` paths are substituted exactly as upstream intends, rather than indiscriminately treewide
  * previously, some passages of documentation were rendered nonsensical; see `intro(1)`
* *the web manuals actually get built*
* we don't hang onto `OBJTYPE` or `SYSVERSION`, as p9p stopped caring about these years ago
* values in `$PLAN9/config` get single-quoted so you can actually source them from `rc`

Additionally, it's simple enough now that it doesn't seem worth holding onto a separate builder script.

For what it's worth, I also tested these changes with `src` at the latest revision, which actually featured a once-in-a-blue-moon change to `./INSTALL`, and everything still worked. Considering there's also a fixed use-after-free in there, I reckon we're due for a version bump soon.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183949
base-commit: 0e0cc471928c9f20253b5c02ccab0829315e66b1
