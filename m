From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Fri, 21 Jul 2023 21:08:59 +0000
Message-ID: <244723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resurrecting https://github.com/NixOS/nixpkgs/pull/102189

Upstream now ships a `.thumbnailer` which we just have to patch a little. I mostly followed the approach of `webp-pixbuf-loader` and added an `avif-thumbnailer`.

I kept the loader in `out` rather than a separate output because 1. it doesn't seem to increase the size that much, and 2. doing the latter means that the `.thumbnailer` also has to live in the loader output (to avoid cyclic references with `out`), which means it won't work "out of the box".

I also specialised `loaders.cache` to `webp-loaders.cache` and `avif-loaders.cache` to avoid collisions when installing multiple loaders into a profile. I can do `librsvg` too but it's a bit more of a hassle so I thought I'd ask first.

Tested `webp-pixbuf-loader` + `libavif` in my user profile with thunar/tumbler's DesktopThumbnailer enabled; both types of thumbnails are rendered correctly.

Closes https://github.com/NixOS/nixpkgs/pull/102189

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244723
base-commit: c17c8dd6042c26a13b3bc617e2899ce30343a7cf
