From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-rebuild: add list option to list existing generations
Date: Tue, 11 Jul 2023 21:07:48 +0000
Message-ID: <242926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242926
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

As was mentioned [here](https://discourse.nixos.org/t/chances-of-landing-changes-to-nixos-rebuild-in-nixpkgs/30254), `nixos-rebuild` lacks significant QoL features. I decided to set about adding them. This pull request adds a long-awaited feature of listing existing generations. The implementation is similar to that of `nix-env --list-generations`, but does not require root privileges. One potential advantage of `nix-env` is that it locks the profile before doing any actions, however I deem that in case of `nixos-rebuild` locking is not necessary (to be honest I'm not sure why you need it in nix-env either, maybe for better consistency?) because the operations is quite simple and is read-only. I can see how, potentially, there could be issues with inconsistent profile states if this option is used for scripting, but I truly don't think it is of any significance (should you even use nixos-rebuild for scripting?)

I would like to get some feedback on these topics:
1. Flakes, whether it works with them correctly or not, I don't really know how to use `nixos-rebuild` with flakes, so any testing will be appreciated (and required if I'm honest)
2. Is «**list**» a good name? I though about two possible names: **list-generations** (to be consistent with `nix-env`) and **history** to be consistent with the modern `nix` toolset. I think **list** is not very descriptive, however being short is surely a good thing.
3. Is manual description any good? Should I change anything?
4. Maybe I shouldn't stick to `nix-env`'s behavior, should I make the output more descriptive?
5. I think this change should be listed in the 23.11 release notes, what do you think?

Any other testing and feedback is greatly appreciated.

###### Things done

Added `list` option to `nixos-rebuild`
Updated `nixos-rebuild`'s manual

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/242926
base-commit: dccc2eb688e100007af70ce20355fe0db457cc41
