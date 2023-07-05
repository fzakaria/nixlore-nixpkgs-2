From: "tarnacious" <tarnacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nitrocli: init at 0.9.0
Date: Wed, 05 Jul 2023 22:39:01 +0000
Message-ID: <241785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241785
X-GitHub-Login: tarnacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add `nitrocli` package:

"nitrocli is a program that provides a command line interface for interaction with [Nitrokey Pro](https://shop.nitrokey.com/shop/product/nitrokey-pro-2-3), [Nitrokey Storage](https://shop.nitrokey.com/shop/product/nitrokey-storage-2-56), and [Librem Key](https://puri.sm/products/librem-key/) devices."

https://github.com/d-e-s-o/nitrocli

Packages are available for:

Arch Linux: [nitrocli](https://archlinux.org/packages/community/x86_64/nitrocli/)
Debian: [nitrocli](https://packages.debian.org/stable/nitrocli) (since Debian Buster)
Gentoo Linux: [app-crypt/nitrocli](https://packages.gentoo.org/packages/app-crypt/nitrocli) ebuild
Ubuntu: [nitrocli](https://packages.ubuntu.com/search?keywords=nitrocli) (since Ubuntu 19.04)

Nixpks already contains a [module](https://github.com/NixOS/nixpkgs/blob/dd05cbb4bd2d408c75725c241da6a41b6a28450a/nixos/modules/hardware/nitrokey.nix#L7) for Nitrokey devices and the "official" [Nitrokey GUI](https://github.com/NixOS/nixpkgs/blob/dd05cbb4bd2d408c75725c241da6a41b6a28450a/pkgs/tools/security/nitrokey-app/default.nix#L13).  

The Nitrokey site links to the CLI tool here:

https://www.nitrokey.com/news/2017/nitrokey-app-library-and-cli

This package currently only supports the Linux platform, but it may be possible to package it to support Darwin too with some work.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I've tested the tools work well, both using `nix build` and by adding my nixpkgs fork as an additional channel on my nixos system. nitrocli is a really great package and I hope we can get it into nixpkgs. 

I haven't reviewed any packages yet, sorry. I'd like to be more involved in the project in the future.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241785
base-commit: d0b4889418d695a6462351914ebdac74039a8b96
