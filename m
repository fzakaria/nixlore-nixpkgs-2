From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Wed, 31 May 2023 00:28:43 +0000
Message-ID: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Update Nyxt from version 2.2.4 to version 3.1.0.
Release notes since 2.2.4:
https://nyxt.atlas.engineer/article/release-3.0.0.org
https://nyxt.atlas.engineer/article/release-3.1.0.org

Fixes:  #217888

This also updates the lisp dependencies needed to build Nyxt 3.1.0 and adds `prompter` which was transferred from Nyxt to an external library not yet on quicklisp, it also changes the build from `nyxt/gtk-application` to `nyxt/gi-gtk-application` since that seems to be the one to package according to Nyxt devs (the makefile and Guix package `gi-gtk`).

I have a few concerns though:

1. Each time Nyxt is launched it for some reason tries to recompile `nasdf` (which it fails since it can't create `/homeless-shelter`) and crashes with an `system nyxt out of date` error, I found several ways to "fix" this, either setting `CL_SOURCE_REGISTRY=$CL_SOURCE_REGISTRY:$(pwd)//` in `postConfigure` which makes it stop trying to recompile itself, using `(asdf:disable-output-translations)` like `stumpwm` does it, which makes it still try to recompile `nasdf` and fails, but makes Nyxt run fine, or setting `HOME=/tmp` which allows Nyxt to successfully recompile `nasdf` in `/tmp/.cache` (Guix sets `HOME=/tmp` for Nyxt as well, may be related?).
I'm a little bit out of my depth here and have no clue why Nyxt would be trying to recompile `nasdf`, it seems to be something to do with `CL_SOURCE_REGISTRY`, but I don't have enough experience with CL to understand this at all :sweat_smile:
I would appreciate if someone more experienced could shed some light as to what is the best solution.

2. Should this PR be split up into multiple? and if so in how many should it be split? I tried to keep the commits be logically separate so this should be easy.

3. I think using `wrapLisp` within Nyxt's `default.nix` (needed to compile Nyxt with the `--dynamic-memory-size` flag to increase the heap size) causes quite a few extra builds, since the way I understand it can't use the cache for all the lisp dendencies of Nyxt, since it uses `wrapLisp`, it might be better to apply `--dynamic-memory-size` globally to `sbcl`?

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235095
base-commit: bb730c1d06610e8f2dc499fb8841605edc5bc39a
