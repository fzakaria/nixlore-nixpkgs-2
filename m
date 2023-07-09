From: "TarCV" <TarCV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mullvad.openvpn-mullvad: 2.5.3 -> 2.6.0
Date: Sun, 09 Jul 2023 01:50:53 +0000
Message-ID: <242385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242385
X-GitHub-Login: TarCV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Update OpenVPN inside Mullvad package to the version (2.6.0) required by the current Mullvad. Fixes #232794

Also I've copied configure flags from Makefile ([1](https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L17-L20) [2](https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L35)) - as I understand it, Mullvad uses them when compiling their builds.
~~There are also additional flags they add only on Linux, not sure how to add them correctly (see https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L35 ).~~

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
    **Tested against NixOS 23.05 I'm running on my system (510d721ce097150ae3b80f84b04b13b039186571)**
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/242385
base-commit: 651beb2a23fb0ae7939c5e0d3c645f487fdaa448
