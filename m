From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] utm: init at 3.2.4
Date: Sun, 09 Oct 2022 19:52:50 +0000
Message-ID: <195274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195274
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds [`UTM`](https://github.com/utmapp/UTM): a GUI application for managing virtual machines on macOS.

---

 I starting trying to build UTM [from source](https://github.com/utmapp/UTM/blob/main/Documentation/MacDevelopment.md) but ended up just packaging their [binary releases](https://github.com/utmapp/UTM/releases) instead. I think it's not _impossible_ to build UTM from source within the sandbox but I think it'll end up taking a fair amount of effort.

 We would need to:
   - essentially recreate most of [`build_dependencies.sh`](https://github.com/utmapp/UTM/blob/main/scripts/build_dependencies.sh) in the package
      + most of the deps are already in `nixpkgs`
      + we'd still want to use UTM's QEMU instead of the one in `nixpkgs`
      + we'd want separate derivations for the deps that we do build (at a glance this looks like: qemu, spice, angle, epoxy, virglrenderer plus some tools like depot/gclient) and then assertions in the main UTM derivation that check that the versions we built match what's [supposed to be in the UTM release](https://github.com/utmapp/UTM/blob/977c2cc9b59eedbf4d82df7bfd2ea6efc85cf369/patches/sources)
   - figure out [what to do for entitlements](https://github.com/utmapp/UTM/blob/main/Documentation/MacDevelopment.md#signed-packages)
      + despite what the UTM docs say, I think it's possible to get by with ad-hoc signing; I think this is essentially the same issue as was already solved for QEMU in nixpkgs (https://github.com/NixOS/nixpkgs/pull/139960)
   - get UTM to build with xcbuild instead of real xcodebuild
      + this is the real blocker; xcbuild doesn't seem to have real swift support and it falls over immediately on the [subcommands used in UTM's build script](https://github.com/utmapp/UTM/blob/977c2cc9b59eedbf4d82df7bfd2ea6efc85cf369/scripts/build_utm.sh#L88)

 So for now I just have this package pull the DMG from the UTM GitHub releases. FWIW, this is what [homebrew seems to do](https://github.com/Homebrew/homebrew-cask/blob/HEAD/Casks/utm.rb) as well.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195274
base-commit: 1845d9b9cca3c2a09fc661fb2e5922a7081dc921
