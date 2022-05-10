From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Tue, 10 May 2022 07:36:39 +0000
Message-ID: <172299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- SDL_compat: init at 1.2.52
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev
- tree-wide: SDL may not have a .dev

###### Description of changes

SDL_compat as a compatibility library that allows using SDL2 for applications otherwise only supporting SDL 1.2

There are a few changes here:

1. introduce SDL_compat
2. rename legacy SDL to SDL_classic (how upstream refers to it)
3. since SDL_compat doesn't have a dev output, change all `SDL.dev` references to `lib.getDev SDL`
4. point `SDL` at `SDL_compat`

Items 1 to 3 are non-controversial and do not affect anything else.

Item 4 does cause breakage for some packages, so we need at least an overview before we make that switch.

I have tested this with `openxcom` which launches properly using the compat library.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172299
base-commit: bf139d83eca3ef5442aa875458193d44ddf9dc6c
