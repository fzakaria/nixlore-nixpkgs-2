From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Sun, 20 Mar 2022 08:04:00 +0000
Message-ID: <164943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Third time's the charm.

# Motivation

This PR adds an option, `boot.initrd.systemd.enable`, that causes NixOS to generate an initrd that uses `systemd` for PID 1. This brings several benefits:

- Upstream units can be used to implement almost all of stage 1 logic, eliminating the need for the many lines of shell scripting NixOS has in its traditional stage 1.
- Early boot becomes parallelized.
- `systemd-ask-password` can be used to request credentials, providing a more streamlined way for early boot tasks to communicate with users.
- Configuration of stage 1 becomes declarative in exactly the same way that systemd in stage 2 is declarative, instead of adding imperative shell scripts in a variety of places.

## How this compares to my previous attempts

This version of a systemd-based initrd has three major improvements over the previous attempts.

1. It is an opt-in alternative to NixOS's traditional initrd, instead of a replacement.
2. It uses the same systemd option types that NixOS uses for stage 2 systemd configuration.
3. It will be implemented piecemeal, instead of in one large PR.
4. The produced initrd appears to be quite a bit smaller than the previous attempts for whatever reason, at just 9.1M (which is quite good compared to NixOS's tradtional initrd).

The third improvement is especially important. This PR only implements the *core functionality* needed to have a systemd-based initrd. There are many things that NixOS's traditional initrd supports that this does not yet. But with this framework in place, we can begin to add those features to the systemd-initrd one by one in separate, parallel PRs.

Notably, this PR does keep the `make-initrd-ng` concept from the previous one. You can check the README included with it in this PR for details, but the short version is that we don't copy full closures into initrd, and we don't patch things. Instead, we try to automate copying only the exactly correct things to their original paths to the best of our ability, and manually add what the automation misses in the `boot.initrd.systemd.objects` option. The benefits are outlined in the README.

This can be tested with `nix-build ./nixos -A vm`.

## What this approach will *not* do

is include a compatibility layer for options like `postDeviceCommands` and the like. Although this is possible in principle with special units that run the concatenated script with `Before=` and `After=` clauses on the appropriate targets, I think this is a bad idea for several reason.

1. It is antithetical to the purpose of using systemd. We want stage 1 to be parallelized, and declarative. These scripts are the opposite of both. It would slow down boot times and make the code for systemd-initrd less clean.
2. These scripts sometimes expect to be run in the user interactive console. Trying to accommodate this would be troublesome.
3. Maddness this way lies. I can only imagine the plethora of complexity and edge cases involved in trying to keep `extraUtils` and the `*Commands` options alive in this initrd.

## Next steps

Here are a number of things to do in future PRs, in very loose, decreasing order of how I view their importance.

- Testing. Currently this will only boot extremely simple setups. It'd be good to know *how* simple that is, and it will be important to test the other things we work on as we go to make sure they work as well.
- Support for the `script` style options in `boot.initrd.systemd.services`. Currently they do not copy the necessary scripts in.
- Proper udev rules configuration.
- Basic LUKS support.
- ZFS / btrfs / LVM / mdadm support.
- Plymouth support
- Networking / SSH support
- Advanced LUKS features (e.g. yubikeys).
- Move activation into stage 1 so that we can immediately switch-root to systemd. This is nice because systemd can serialize and deserialize some useful information if it knows it's switch-root'ing to systemd.

Most of these should be doable independently of each other, and likely need little more API than the core functionality provided by this PR.

---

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164943
base-commit: 18f19c2bb896bdcc405f912216530f58e5ac92be
