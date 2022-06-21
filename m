From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ib-tws, ib-controller: remove deprecated packages
Date: Tue, 21 Jun 2022 21:22:08 +0000
Message-ID: <178492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178492
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

These packages rely on the defunct unixmacosx latest.jar.
They have been replaced by Install4J-based offline and online installation scripts.

Offline:
https://www.interactivebrokers.com/en/trading/tws-offline-installers.php
Offline direct link:
https://download2.interactivebrokers.com/installers/tws/latest-standalone/tws-latest-standalone-linux-x64.sh

Online:
https://www.interactivebrokers.com/en/index.php?f=15999&ns=T

Arch Linux also uses the offline installer with bundled JRE:
https://aur.archlinux.org/packages/ib-tws

The issue is that there is no official version history, only a link to the most recent version, and that linked script is updated occasionally by IB.

@clefru, a Github user, created a Nix expression using the offline installer and `oraclejre8` from nixpkgs, which is probably not officially supported by IB but appears to be working for him:
https://github.com/clefru/nur-packages/blob/master/pkgs/ib-tws/default.nix

I had created my expression and attempted to include it in nixpkgs before discovering @clefru's NUR repo, but I realized it would not work in nixpkgs well due to the relatively high update frequency of the single `tws-latest-standalone-linux-x64.sh` URL. The linked file is sometimes updated twice in a week.

Older versions that have already been installed continue to function normally, but the Nix expression must be updated as soon as IB updates the install script, or new installations will fail with a bad checksum. That appears to be impossible to accomplish with the standard nixpkgs update process, so I believe ib-tws is better suited for decentralized NUR unless IB starts providing a version history.

My expression, which uses the bundled JRE 1.8.0 202 extracted from the installer script, is now part of my NUR repo, and I'll keep updating it as I use it on a daily basis:
https://github.com/k3a/nurpkgs/blob/main/pkgs/ib-tws/default.nix

To avoid confusion, I am changing the PR to remove these deprecated `unixmacosx latest.jar-based` expressions which are now useless. .

Fixes #40784
Replaces #8142
cc @ts468 @garbas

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178492
base-commit: efe337790d20e9426dc3067cbc280ae3b22c534a
