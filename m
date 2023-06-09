From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] SANE improvements
Date: Fri, 09 Jun 2023 15:56:48 +0000
Message-ID: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This improves and extends the configurability of SANE.
Right now, it's still in "Draft" state, but I hope to finish it within the next few days.

Changes:
- [x] 7cd54c285f10 - nixos/sane: don't disable partially matching backends
- [x] 7972d8fdc67a - nixos/sane: allow to enable backends, which are disabled by default
- [x] 4d8b134d33d - nixos/sane: use dedicated dynamic user for `saned`
- [x] 2f7a970c1281 - nixos/sane: make listen addresses of `saned` configurable
- [x] 12f87f0ce487 - nixos/sane: add option to enable/disable airscan support
- [x] ensure `pkgs.sane-airscan` is removed from `hardware.sane.extraBackends` when `hardware.sane.airscane.enable = false` (explicitly configured) and a corresponding warning is emitted (now part of 12f87f0ce487)
- [x] 46dd54521e9c - nixos/sane: rename `netConf` option to `remoteHosts` (Also change its type from a string to a list of strings (remote hosts/IP addresses).)
- [x]  2ee0465af44c - add `services.saned.openFirewall` to allow remote clients to connect to a local `saned` instance
- [x] 37e3fc28dd0e - nixos/sane: add tests for sane/sane-net/saned
- [ ] update descriptions/examples of all sane config options to improve partially confusing explanations (**WIP**)
- [ ] handle Avahi/systemd-resolved (mDNS) configuration when `hardware.sane.airscane.enable = true`
- [ ] further lockdown of `saned@.service` to reduce potential outfall of vulnerabilities
- [ ] write release notes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236869
base-commit: 35d9945bf583e4665699bca4fff99a73979473a3
