From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/network-interfaces-systemd: support and require defaultGateway.interface
Date: Tue, 03 Oct 2023 01:13:48 +0000
Message-ID: <258695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258695
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### Support `defaultGateway.interface`

When `interface` and `address` are both specified, we can set `Gateway=` on the named interface. The existing logic assumes `interface` is not set (since it's guarded by assertion) so we now disable it when `interface` has a value.

As a bonus, we now support the `defaultGateway.metric` option when `interface` is set.

### Require `defaultGateway.interface`

The logic for configuring a gateway without an interface specified adds a route with `Gateway=` to *every interface* configured by NixOS for networkd. This leads to nonsensical configurations like the following:
```ini
[Network]
DHCP=no
Address=192.168.0.1/24

[Route]
Gateway=10.0.0.1
GatewayOnLink=false
```
We remove this logic and make `defaultGateway.interface` required to configure a default gateway when using networkd.

We can ignore the removal of `GatewayOnLink` because systemd defaults it to "no" anyway.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - [x] `nixosTests.networking.networkd.*`
    - [x] `nixosTests.networking.scripted.static`
    - [x] `nixosTests.networkingProxy`
    - [x] `nixosTests.systemd-networkd`
    - [x] `nixosTests.systemd-networkd-vrf`
    - [x] `nixosTests.systemd-networkd-ipv6-prefix-delegation`
    - [x] `nixosTests.systemd-networkd-dhcpserver`
    - [x] `nixosTests.systemd-networkd-dhcpserver-static-leases`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/258695
base-commit: 679733b3adb6ab06154adb93c345e75fd3f1c2ab
