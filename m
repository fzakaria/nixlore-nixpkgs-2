From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/udev: Fix hwdb conflict handling; build with systemdb-hwdb
Date: Fri, 21 Apr 2023 20:16:11 +0000
Message-ID: <227499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227499
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to systemdb-hwdb to build the udev hwdb.bin, as "udevadm hwdb" is deprecated. This fixes an issue where the order of conflicting keys is not respected.  The systemd-hwdb command creates a newer format (v3) of hwdb.bin that respects the ordering of duplicate keys, with later values replacing earlier occurrences.

A release note is included, as some mappings may be affected.

###### Description of changes

**Additional notes and testing:**
Duplicate keys can occur when there are multiple matching hwdb entries. Consider:
https://github.com/systemd/systemd-stable/blob/v253.2/hwdb.d/60-keyboard.hwdb

At line 566, a generic Hewlett Packard system defines:
  KEYBOARD_KEY_81=fn_esc

At line 813, there is an override for a specific HP Model (HP Dev One):
  KEYBOARD_KEY_81=f20   # Fn+F8; Microphone mute button

When the conflicting entries for KEYBOARD_KEY_81 are processed in the
intended order, the HP Dev One will have its KEYBOARD_KEY_81 scan code
interpreted as f20 (microphone mute). However, when hwdb.bin is built
with "udevadm hwdb", this is not the case.

This can be demonstrated with a simplified query, as follows:

  systemd-hwdb query evdev:atkbd:dmi:bvn:bvr:bd:svnHP:pn:rvnHP:rn8A78: | grep 81

When hwdb.bin is built with "udevadm hwdb", the output is incorrect:
  KEYBOARD_KEY_81=fn_esc

When the hwdb.bin is built with this commit using systemd-hwdb, the
output is correct:
  KEYBOARD_KEY_81=f20

For more information, See the following systemd PRs:

  udevadm: emit deprecation notice in udevadm hwdb
  https://github.com/systemd/systemd/pull/25714

  hwdb: return conflicts in a well-defined order
  https://github.com/systemd/systemd/pull/4199

The way multiple matching records are expected to combine is also described in the man page for hwdb.
###### Things done

- Built on platform(s)
  - [x ] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227499
base-commit: e025c6f560d19c5c72bfcc770bb5e9d18295d0d4
