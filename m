From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Wed, 02 Aug 2023 02:32:43 +0000
Message-ID: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

It is now possible to cross compile the *entire* NixOS installer image (see https://github.com/NixOS/nixpkgs/pull/194153).  This means you can do builds for *every* platform at the speed of your *fastest* builders, no matter what architecture they belong to.

Unfortunately the incantation for doing this is quite awkward and cryptic (it took me many tries to come up with something that worked!):
```
nix-build nixos \
  -A config.system.build.sdImage \
  --arg configuration '{config,lib,pkgs,...}@args: (import ./nixos/modules/installer/sd-card/sd-image-mips64el.nix args) // { nixpkgs.hostPlatform = lib.systems.examples.octeon; nixpkgs.buildPlatform = builtins.currentSystem; }'
```
That last line is pretty un-user-friendly.

Let's give *optional* command line arguments `build` and `host` (just like `./configure`) to `nixos/default.nix`, so users can instead type something more readable:
```
nix-build nixos \
  -A config.system.build.sdImage \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-mips64el.nix \
  --arg build builtins.currentSystem \
  --arg host '(import ./lib).systems.examples.octeon'
```
Note that `--arg system` will always produce a native build, never a cross build.  This will    fail unless you are using remote builders (or unless you pass `--arg system builtins.currentSystem`, in which case the argument is pointless).

Using `--arg host` and `--arg build` provides more intuitive behavior, and is the only way to get    cross-compiled builds.

- The default value for `host` is `build`.
- The default value for `build` is `builtins.localSystem`.

So

- `--arg build foo` by itself gives you native `foo`-build
- `--arg host foo` by itself gives you cross builds using `builtins.currentSystem` as the `buildPlatform` and `foo` as the `hostPlatform`.
- Both `--arg build` and `--arg host` together let you specify any kind of build (most explicit form).  In particular, if you have remote builders whose `builtins.currentSystem` doesn't match your local machine's `builtins.currentSystem`, you want to use this form.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/246690
base-commit: 9d10b637e46e87fd3dcb40402ea6418e60ac433c
