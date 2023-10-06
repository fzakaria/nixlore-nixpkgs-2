From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Fri, 06 Oct 2023 15:39:01 +0000
Message-ID: <259405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Previously, chrony practically ignored the RTC and keeping the RTC on time was done on shutdown.

There are three different ways for chrony to handle the RTC:
- `rtcsync`: Copy system clock to RTC every 11 Minutes, without tracking the RTC drift.
- `rtcfile`: Track the drift of the RTC relative to the synchronized system time. This writes the drift and offset to file on shutdown of chrony (or manual `writertc` in `chronyc`), but does not update the RTC.
- `rtcfile` + `rtcautotrim`: If `rtcautotrim` is enabled and the error exceeds the specified maximum error, chrony updates the RTC. It can also be done manually with `trimrtc` in `chronyc`.

The latter configuration is pretty much guaranteed to be the best for both long-running servers and intermittently running devices.
See also what the [ArchWiki Page for chrony](https://wiki.archlinux.org/title/Chrony#The_hardware_clock_(RTC)) has to say to this.

Since chrony is now in charge of updating the RTC, it is disabled when running chrony and having the new `enableRTCTrimming` option enabled.
I wanted to call it `rtcSync`, but decided against it as `rtcsync` does the naive handling of the RTC, which is less useful.

Since it is the most sane default when running chrony, I enabled it by default.

## Things done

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/259405
base-commit: 61202fc8677a6e9e0a82eb6610eeef28852fc790
