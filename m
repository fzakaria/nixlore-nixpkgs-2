From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Thu, 16 Jun 2022 00:29:17 +0000
Message-ID: <177819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177819
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Update VCV Rack from 1.1.6 to 2.0.6 and add a desktop item. The major version change comes with a significantly different set of dependencies.

This combines two pull requests that had been closed because their developers didn't have the time to work on them: #111042 and #148479. The latter pull request in particular was open for a long time and underwent a lot of changes. VCV Rack 2 has now been the dominant major version of the application for some months and it is growing harder for people to even use VCV Rack 1 because the plugins for it aren't receiving updates, so at this point I would recommend to switch over to this derivation entirely instead of keeping a separate derivation for VCV Rack 1. Personally, I've been using Rack 2 compiled from source on my machine for some time now.

The license of VCV Rack has changed from BSD to GPL3+, and one of the maintainers asked to be removed in #148479.

I dropped some code that forced nix-build to use gcc11 because gcc11 is now the default gcc in nixpkgs.

Long lists (of dependencies etc) were changed to one-item-per-line format for cleaner future commits.

I've been testing this on NIxOS 22.05.

If someone is going to make a derivation for VCV Rack 2 Pro, it will have to be a separate derivation using `requiredFile`. The Pro version has a separate, proprietary/commercial codebase and is distributed in binary form. I won't be doing it because I don't have Pro and don't plan on buying it. (I've bought some plugins that financially support the VCV team instead).

Closes https://github.com/NixOS/nixpkgs/issues/149427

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
GitHub: https://github.com/NixOS/nixpkgs/pull/177819
base-commit: 03b7aee916ed3ddff317e6d71403f2320457dc1b
