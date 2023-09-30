From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add network library with IPv4 conversion functions.
Date: Sat, 30 Sep 2023 18:53:18 +0000
Message-ID: <258250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258250
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds a network library to `lib` with functions for IPv4 conversions. Many core and supplementary modules can benefit from simple Nix functions that do IPv4 cidr/address/mask conversions. Examples include:
 - `dhcpd`
   -  https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/networking/dhcpd.nix#L114
 - `networking.interfaces`
   - https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/tasks/network-interfaces.nix#L199
   - https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/tasks/network-interfaces.nix#L223
 - `flannel`
   - https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/networking/flannel.nix#L44
   - https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/networking/flannel.nix#L106
   - https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/networking/flannel.nix#L116
   - https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/networking/flannel.nix#L125
 - `fail2ban`
 - `postgrey`
 - `tinc`

Example of how configuration can be improved using the new network library. This helps minimize the chance for typographical errors.
```nix
# before
services.dhcpd4.extraConfig = ''
  option subnet-mask 255.255.255.0;
  option broadcast-address 192.168.1.255;
  option routers 192.168.1.5;
  subnet 192.168.1.0 netmask 255.255.255.0 {
    range 192.168.1.100 192.168.1.200;
  }
''
```
```nix
# after
services.dhcpd4.extraConfig = let
  props = lib.networking.ipv4.getNetworkProperties "192.168.1.5/24";
in
  ''
    option subnet-mask ${props.subnetMask};
    option broadcast-address ${props.broadcast};
    option routers ${props.ipAddress};
    subnet ${props.networkId} netmask ${props.subnetMask} {
      range ${props.firstUsableIp} ${props.lastUsableIp};
    }
  ''
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258250
base-commit: a473ea53e4b99b8df7fb51cd9e6c90bd09f836c6
