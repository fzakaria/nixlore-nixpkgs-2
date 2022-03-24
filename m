From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-2-init: Clean up legacy commands
Date: Thu, 24 Mar 2022 20:01:10 +0000
Message-ID: <165684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165684
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- `/etc/fstab` is not needed at all, meaning that we don't have to create `/etc` either because it's already being done by the `etc` activation snippet
- Get rid of `usbfs` which is deprecated and not mounted on modern USB-capable hardware afaic
- Don't call `hwclock` since that seems to be done by systemd already
- The regression test proves that everything still works when the `mkswap` is removed
- Don't create `/bin` and `/home` since the `binsh` and `etc` activation snippets already do this
- Use `systemd-tmpfiles` for:
  - Creation of `/etc/nixos`, `/nix/var` `/run/lock`, `/var/db`
  - Removal of `/etc/mtab*`, `/etc/{group,passwd,shadow}.lock`, `/nix/var/nix/gcroots/tmp`, `/nix/var/nix/temproots` **on boot**
  - Linking `/etc/mtab` to `/proc/mounts`, `/var/lock` to `/run/lock`, `/nix/var/nix/gcroots/booted-system` to `/run/booted-system`
  - `/var/log`, `/var/lib`, `/tmp`, `/var/run` are already created by the default systemd tmpfiles rules

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) → `simple`, `systemd`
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165684
base-commit: 5fbddc8d5888d7029dfa70b86d44a5e8d075b760
