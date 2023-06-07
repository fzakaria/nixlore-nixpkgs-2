From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 07 Jun 2023 07:20:15 +0000
Message-ID: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR introduces a way to start a Rust REPL (Evcxr) using an arbitrary set of packages. It's inspired by `python.withPackages`.

Example:
```bash
> gh pr checkout 236407 # Check out this branch
> nix run --impure --expr 'with import ./. {}; evcxr.withPackages ["rand"]'

Welcome to evcxr. For help, type :help
Startup commands will be loaded from /nix/store/.../init.evcxr
>> use rand::prelude::*;
>> let x: u8 = random();
>> println!("{}", x);
56 
```
I think this is cool because it builds on the existing Nixpkgs Rust infrastructure, and theoretically should work for any subset of packages in the Crates.io registry, as long as Cargo is capable of resolving that subset.

Note that Evcxr is capable of downloading dependencies on the fly using `:dep` commands. However, the approach in this PR is entirely Nix-managed.

CC Rust team members: @figsoda @Mic92 @tjni @winterqt @zowoq
Also Evcxr maintainers: @protoben @Ma27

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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236407
base-commit: dfdbcc428f365071f0ca3888f6ec8c25c3792885
