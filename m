From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] funkin: init at 0.4.1
Date: Thu, 10 Mar 2022 17:34:06 +0000
Message-ID: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add the funkin package, for the Friday Night Funkin game

Reuse work done for https://github.com/NixOS/nixpkgs/pull/116800 , with many changes

Friday Night Funkin is an small rhytym video game, that got popular recently (well, recently when this was originally worked on. This is now about 1 year ago) (and with all the time I spent not updating that PR, you could probably add 2 years).

It now have many source ports. I have made a generic tool to compile them, but I do not really know if they should be included in nixpkgs (some of them are really good, thought). I'll probably do some change in the way I handle it in my NUR, to take inspiration on python-on-nix.

NUR is here : https://github.com/marius851000/funkinnur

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I made many changes in here compared to the original to acknowledge for the changes made with the various updates.

Of note:
- I made an overrideHaxeLibFromHMM builder tool to use the lock file used by the game
- I made various changes to many haxelibs, and added more (in particular, some comments regarding how to use hxcpp’s cache, work relating to caching, and making a few things build from source, thought I think there might be some leftover)
- I patched the game to save data in ~/.local/share/FunkinCrew/ instead of the current working dir.

I haven’t tested cross compilation, or compilation on any other arch that x86_64 for that matter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163583
base-commit: a42598ad1a29e802ef3836355d64f073aee5c6e0
