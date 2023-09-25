From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cairo: 1.16.0 -> 1.18.0
Date: Mon, 25 Sep 2023 20:57:24 +0000
Message-ID: <257332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257332
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

A new stable release of cairo :partying_face:

A few caveats though - the build system has changed to meson, with autotools-based build being removed, so quite a few changes were needed to the package. It'll probably be a bit of a team effort getting everything working again as it should:

 - A FreeBSD hack had to be removed as it was no longer relevant to the meson build. A FreeBSD person is needed to test this.
 - Someone who's deeply into pkg-config files should look at the generated should look at the generated pc files and see if the removed "Work around broken `Requires.private' that.." hack needs to be reinstated.
 - It looks like some effort went into headless/X11-less builds and it would be good to check this doesn't screw up anyone's use cases for that.
 - We might at some point be able to get the tests working but these depend on ghostscript and poppler (and possibly more), so issues around circular dependencies would need to be addressed (not to mention dragging in X11..)

Some unfixable caveats:

 - OpenGL support is gone in 1.18.
 - The ability to disable pdf (or ps) support isn't exposed as a user-settable meson option. We'd have to hack the internal flag `CAIRO_HAS_PDF_SURFACE` if that was important to anyone.

I have successfully built the `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform` & `pkgsi686Linux` variants, and built quite a few reverse dependencies on nixos x86_64 and macos 10.15 without issue.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257332
base-commit: a09f7f5b08c0030beb3274025d40797ef46bfeca
