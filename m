From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] gccWithoutTargetLibc: if glibc, enable threads and pass headers
Date: Mon, 03 Jul 2023 03:04:08 +0000
Message-ID: <241208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: see update [below](https://github.com/NixOS/nixpkgs/pull/241208#issuecomment-1624164228) :warning:

###### Description of changes

If `${targetPackages.glibc}/include/stdio.h` does not exist during the `configurePhase` of `pkgsCross.*.gcc.libgcc`, the stack unwinder will be silently disabled.

The resulting libgcc_s.so will deliberately crash any process which attempts to use `pthread_cleanup_push()` or similar calls.

This PR ensures that `${targetPackages.glibc}/include/stdio.h` *does* exist during the `configurePhase` of `pkgsCross.*.gcc.libgcc`, so we get an unwinder-capable `libgcc_s.so`.

This also adds a new package `glibcHeaders`, which allows to build the glibc headers without first having built a targetPlatform compiler.  This is needed in order to break the dependency cycle between glibc and libgcc.  Additional details are in the commit message for that particular commit

##### Closes:

- https://github.com/NixOS/nixpkgs/issues/213453

##### Includes

- https://github.com/NixOS/nixpkgs/pull/241206
- https://github.com/NixOS/nixpkgs/pull/238154

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241208
base-commit: ee5cc38432031b66e7fe395b14235eeb4b2b0d6e
