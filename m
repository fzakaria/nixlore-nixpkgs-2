From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dhcpcd: don't solicit or accept ipv6 router advertisements if use static addresses
Date: Wed, 04 Jan 2023 15:17:02 +0000
Message-ID: <209045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209045
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Don't solicit or accept IPv6 Router Advertisements if enabled static IPv6 addresses.

When using IPv6 address allocation via SLAAC and a static IPv6 address on the computer, the `dhcpcd` client gives these messages every 10 seconds:
```
jan 04 12:40:08 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:40:18 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:40:28 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:40:38 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:40:48 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:40:58 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:41:08 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:41:18 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:41:28 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:41:38 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
jan 04 12:41:48 test-vm dhcpcd[5556]: enp1s0: requesting DHCPv6 information
```
cc @ncfavier @blitz @flokli

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209045
base-commit: 83ba52e31aa3eb2758858a29ad6581753775f42d
