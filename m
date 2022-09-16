From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/38] nixosTest: make modular
Date: Fri, 16 Sep 2022 18:44:34 +0000
Message-ID: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Why

 - Generated docs
 - Type checking
 - Overrides for interactive use
 - Reusable test fixtures with `imports`
 - Replace test logic with `disabledModules`
 - Work towards generalized test matrix feature (#176557)
 - Some other fixes

Closes #171396

##### What

 - Move `testing-python.nix` logic and `build-vms.nix` logic into modules
 - Rewrite the node numbering logic
 - Write docs

Extracted from #176557

Hydra: 4299c1749d35ab472d56174404ba420df9d3febe https://hydra.nixos.org/eval/1781169?compare=1780016

First nixos-unstable: https://hydra.nixos.org/eval/1782482

"removed" attributes
 - `ec2`: `meta.broken` now applies to test runner
 - `fcitx`: `meta.broken` now applies to test runner
 - `gocd-agent`: `meta.broken` now applies to test runner
 - `hadoop`: rename the attr path to include system
 - `hocker-fetchdocker`: `meta.broken` now applies to test runner
 - `installed-tests.xdg-desktop-portal`: `meta.broken` now applies to test runner
 - `mariadb`, `mysql`: now runs on both `system` types, changing the attr path
 - `pulseaudio`: now runs on both `system` types, changing the attr path
 - `shadowsocks`: now runs on both `system` types, changing the attr path
 - `zigbee2mqtt`: `name` has already been added in master. merge will fix this.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191540
base-commit: ba5eefc625ef9179f0f5d885202fd6182487cd0c
