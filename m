From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] s25rttr: init at 0.9.5
Date: Sat, 02 Apr 2022 20:20:39 +0000
Message-ID: <166966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166966
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

RTTR is a settler 2 clone, which re-implements the game to bring classical settler 2 to modern OS and also adds a lot of (optional) things to the game, like multiplayer and other game changes, while keeping "old" game experience in mind.

The game itself requires the user to own a original copy of the game (to be more specific Settler 2 Gold Edition), as its using the originals games assets.
The files have to be placed at a specific folder by the enduser.
The game will exit with a console message if the game files are not placed at the expected directory.

Upstream places the game files in the application directory of the game itself, which is not possible for nix users as the store is read only.
Preloading the files to the store and depending on them should result in a variant which will never be build by hydra, which is a non-optimal user experience.
So in a discussion with NoobZ and me on the unofficial nixos discord and another discussion between a person from upstream (s25rttr) and me, i came to the solution presented here.

The game directory points to `/var/lib/s25rttr/S2`. That place may be not optimal, but i dont see another predictable folder where to look for the files, as long as its not definable on runtime.
The game does not need S2 proprietary files on compile time, they are just loaded on game start.
So building it with hydra should be fine.

The game itself builds fine that way and is also in a usable state. I have tested some minutes in single player and joined a multiplayer session opened with upstream builds (started local with steam-run).

Every feedback is welcome, if someone has a better idea for the game-data solution, i would be happy to test it out.

The package just needs SDL2 withStatic=true due https://github.com/NixOS/nixpkgs/pull/149601 not being merged, and the CMake plugin searches for libSDL2main.a to read out the versions.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166966
base-commit: 234bc946485babfed3252162836d4e980b43797d
