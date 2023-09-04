From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 12:44:17 +0000
Message-ID: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Before this, there is no way of getting a native version (build == host) of a cross-compiling nixpkgs. I looked through `/pkgs/top-level` as well as run the expression below, and did not find anything that could give me non-cross compiled packages.
```nix
> pkgs = import <nixpkgs> { crossSystem.config = "aarch64-unknown-linux-gnu"; }
> builtins.filter (x: (builtins.tryEval pkgs.${x}).success && (pkgs.${x}.buildPlatform or { }).isAarch64 or false) (builtins.attrNames pkgs)
[ ]
```
This PR adds a new entry called `pkgsNative`, that gives you access to these packages. This can be helpful on the somewhat common scenario when one specific package does not cross-compile, and can unblock work that would otherwise be dependent on fixing the cross-compiling of the package first. It can also help reduce the number of rebuilds, by using some non-cross-compiled packages from `cache.nixos.org` (somewhat like it's described on [the lazy cross compiling entry of nixos.wiki](https://nixos.wiki/wiki/Cross_Compiling#Lazy_cross-compiling)), without having to manually instantiate 2 versions of nixpkgs.
```nix
> pkgs = import ./. { crossSystem.config = "aarch64-unknown-linux-gnu"; }
> with pkgs; buildPlatform == hostPlatform
false
> with pkgs.pkgsNative; buildPlatform == hostPlatform
true
```
Just a sanity check, but as expected it produces the same hashes.
```nix
> pkgs = import ./. { localSystem.config = "x86_64-unknown-linux-gnu"; }
> pkgs.pkgsCross.aarch64-multiplatform.pkgsNative.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»
> pkgs = import ./. { localSystem.config = "aarch64-unknown-linux-gnu"; }
> pkgs.pkgsNative.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253261
base-commit: 5fcc0209794a34f0661ab4b852f05f38965a4d84
