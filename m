From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: disable KUnit
Date: Mon, 07 Aug 2023 22:15:27 +0000
Message-ID: <247826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247826
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes a crash when loading the vc4 driver

## Description of changes

Fixes parts of https://github.com/NixOS/nixos-hardware/issues/631
The downstream vc4 driver uses kunit tests: https://github.com/raspberrypi/linux/blob/9d516c9f10eb7c6950131488e9893d3c1530c0dc/Documentation/gpu/vc4.rst#kunit-tests

When it is detected that the driver is running in a kunit test, it frees an allocation that is later needed to work with real hardware.

> Let's free the dlist allocation right away if
> we're running under kunit, we won't risk a dlist corruption anyway.

[vc4_hvs.c](https://github.com/raspberrypi/linux/blob/9d516c9f10eb7c6950131488e9893d3c1530c0dc/drivers/gpu/drm/vc4/vc4_hvs.c#L494)

For some reason, when our config has CONFIG_KUNIT=m, it believes it is running in a kunit test and this leads to a crash such as https://github.com/NixOS/nixos-hardware/issues/631#issuecomment-1585757552.

Raspbian does not have AUTO_MODULES like we have, so there CONFIG_KUNIT is always 'n'.

I'm not entirely sure if this is the correct place to add it, but seemingly there is no other place either.

Upstream bug report: https://github.com/raspberrypi/linux/issues/5568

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
GitHub: https://github.com/NixOS/nixpkgs/pull/247826
base-commit: 600c18b5115064acace3753f1b07c131883a904b
