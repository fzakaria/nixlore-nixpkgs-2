From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:36:41 +0000
Message-ID: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A graphical Unix-like operating system for desktop computers! [SerenityOS](https://serenityos.org) is a love letter to '90s user interfaces with a custom Unix-like core. It flatters with sincerity by stealing beautiful ideas from various other systems.

![image](https://user-images.githubusercontent.com/13267947/184506957-510817c7-472f-4219-ae87-68ae4704ad27.png)

I've spent about a week working on porting nixpkgs to SerenityOS. I wanted to play around with both lower-level nixpkgs infra and SerenityOS for the first time and this was a super fun project to do both! There's still plenty of work to be done but I wanted to get it out for play/testing/feedback from both the nix and serenity side.

Bootstrapping stdenv got very complicated but I'm proud that this builds entirely from source with no bootstrapping binaries required.

This is able to build against the SerenityOS main branch without any patches. I am planning a PR to make the nix profile work out-of-the-box, and start an overlay for Serenity specific package fixes.

:^)

###### How to test
```sh
# Cross-compile a package
nix-build . -A pkgsCross.x86_64-serenity.hello

# Install the closure into your SerenityOS system
nix copy --to $SERENITY_DIR/Build/x86_64/Root/ ./result --no-check-sigs

# Optional: Install a profile for easier access (WIP)
mkdir -p $SERENITY_DIR/Build/x86_64/Root/nix/var/nix/profiles/per-user
nix profile install --profile $SERENITY_DIR/Build/x86_64/Root/nix/var/nix/profiles/per-user/default ./result
nix copy --to $SERENITY_DIR/Build/x86_64/Root/ $SERENITY_DIR/Build/x86_64/Root/nix/var/nix/profiles/per-user/default --no-check-sigs

# Start SerenityOS!
cd $SERENITY_DIR
Meta/serenity.sh run
```
Serenity patch to load the nix profile automatically https://gist.github.com/emilytrau/2c4f8346ca71405527521fbbe0113989

###### Todo

- [x] There is a pre-libc bootstrapping stage where we "manually" compile a GCC cross-compiler toolchain from source. I think this is a bit hacky and ideally it could leverage the existing nixpkgs tooling
- [x] Package SerenityOS's libraries. The toolchain is able to compile simple programs right now, but packages with more complex features (eg. SDL2) will need the libraries to integrate with the OS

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@NixOS/exotic-platform-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186484
base-commit: 213c414144314e5f3e1aec91c4ab36878a524638
