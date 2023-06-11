From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] djgpp: init at 12.2.0
Date: Sun, 11 Jun 2023 05:46:31 +0000
Message-ID: <237151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Introduce [DJGPP](https://en.wikipedia.org/wiki/DJGPP), a port of GCC for DOS systems. Note that [watcom tools](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=watcom) which provide similar functionality from a (previously) commercial compiler are already in nixpkgs.

This derivation is based on [this](https://github.com/andrewwutw/build-djgpp) build script which automates much of the process, including applying the various packages necessary to support this ~1989 software. The [DJGPP homepage](https://www.delorie.com/djgpp/) has the full details.

i686 patch is based on an [issue](https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755) on the same project.

This is based on GCC 12, which is naively compiled from the GNU sources. Nixpkgs' own GCC builds contain various patches which are not present here, because frankly I don't understand them. I welcome some expert review here.

Note that the compilation can take 20+ minutes.

Fun fact, DJGPP was used to build the [DOS version of Quake](https://github.com/search?q=repo%3Aid-Software%2FQuake+djgpp&type=code)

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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237151
base-commit: d4317fa9432de8961c65d2e95b3a598832daf8f3
