From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] flake.nix: inject Nixpkgs revision into `lib`
Date: Tue, 11 Jul 2023 00:09:50 +0000
Message-ID: <242732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

When using Nixpkgs as a flake, the `lib.nixosSystem` function injects a module to set the revision and version suffix accordingly. However, `lib.trivial.revisionWithDefault default` is always `default` and `lib.trivial.version` always looks like `"YY.MMpre-git"`. That means that e.g. `lib.versionOlder lib.trivial.version "23.05"` is true even on the 23.05 release branch, which is confusing, can break version compatibility checks, makes the `lib` version information inconsistent from the `system.nixos.*` options even inside a NixOS configuration, and just generally means that non-NixOS consumers have to do [complicated](https://github.com/LnL7/nix-darwin/blob/83620edf499ba8033ad43d4f5edc50fdf3eeee5f/modules/system/version.nix#L20-L31) [dances](https://github.com/nix-community/home-manager/pull/4215/commits/832cca945cdcd02b81d535780c49e9f4aa126b19) to try and figure out the Nixpkgs version when using flakes.

These commits inject the revision information into `lib` instead, so all of `nixpkgs.lib.trivial.version`, `nixpkgs.legacyPackages.x86_64-linux.lib.trivial.version`, and `nixpkgs.lib.nixosSystem { modules = [ ({ lib, ... }: ... lib.trivial.version ...) ]; }` yield the correct result. (`(import nixpkgs { ... }).lib.trivial.version` will still be broken by default, unfortunately; I don't see any way to fix that. That's fine as long as you're only importing it for the package set and not for `lib`, though, which thankfully is how NixOS does it.)

Context [from `#dev:nixos.org`](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$kwovKUdWYPw30nGQS_obpbii_4znCLYCUojeoFF-VSw?via=nixos.org&via=matrix.org&via=nixos.dev):

> **<@emilazy>** is there a fundamental reason nixpkgs as a flake has e.g. `lib.version` -> `"23.05pre-git"` even on a release branch (which is `lib.versionOlder` than 23.05!), and `lib.trivial.revisionWithDefault null` -> `null`? that is, I know it doesn't have access to the git repository to compute the revision, but it *does* have access to it via `self.rev` and I don't see why that can't be piped through in the same way that `nixosSystem` uses it - but maybe there's a good reason for it?
> **<@emilazy>** the "23.05 is older than 23.05 if you're using flakes" thing seems particularly unfortunate
> **<@RaitoBezarius>** that sounds like a bug
> **<@RaitoBezarius>** opening the PR would at least create the discussion :)

Marking this for backport to 23.05 as I think the resulting behaviour is strictly better/less buggy and the backwards compatibility risk is small, but I'll remove it if there's disagreement on that.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/242732
base-commit: 04dc69b62ec24a462585c1e705b711e2e05f3080
