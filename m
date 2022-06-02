From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opensnitch-ui: fix events table and notifications
Date: Thu, 02 Jun 2022 14:49:48 +0000
Message-ID: <175954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175954
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The events table (first tab) in opensnitch-ui stopped populating in 22.05 and allow/block notification failed to pop, leaving users scratching their heads wondering why the internet isn't working :D

The issue was traced back to bad imports. Upstream had this sorted in the Makefile: https://github.com/evilsocket/opensnitch/blob/master/ui/Makefile#L8
So I've done the same: https://github.com/RamKromberg/nixpkgs/blob/a82364af80ac25d4f0d7ef672203b760d582d987/pkgs/tools/networking/opensnitch/ui.nix#L41

Additionally, the IPASN data files were missing from the pyasn's pypy package so lookups weren't being performed. Arch copied them from the github package so I followed their example: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-pyasn

Otherwise, I also tweaked the site-package strings so they won't break over future version changes.

NOTE: Please backport to stable as opensnitch-ui is currently broken.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175954
base-commit: 7b978692857ec63ac43f106628fa818e2b75af27
