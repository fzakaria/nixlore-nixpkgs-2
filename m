From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] networkmanager: 1.30.4 -> 1.30.6
Date: Sat, 17 Jul 2021 10:01:08 +0000
Message-ID: <130442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130442
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/1.30.6/NEWS
```
===============================================
NetworkManager-1.30.6
Overview of changes since NetworkManager-1.30.4
===============================================

* By default, don't touch existing traffic control (TC) configuration
  on devices.
* Send ARP announcements only when the interface gets carrier.
* Support the 'peer_notif_delay' bond option.
* Always start DHCPv6 on the default interface when an IPv6 prefix
  delegation is needed.
* Prefer the IPv4 address to determine the system hostname via address
  lookup.
* Support DHCP option 249 (Microsoft classless static route) with the
  internal nettools client.
* Force a restart of hostname resolution via DNS on signal SIGUSR1
  when resolv.conf is not managed by NetworkManager.
* Fix adding duplicate iptables rules for shared mode.
* Fix parsing of Wi-Fi Information Element (IE) for Microsoft Network
  Cost.
* Fix parsing of empty DHCP option 40 (NIS domain name) in the
  internal nettools client.
* Other various bugfixes.
```
I'm opening this directly against 21.05 as there's #127461 for unstable already (update to 1.32.x). If a backport is preferred though, I can close this and reopen 1.30.6 against unstable, and rebase that PR to be a version bump from 1.30.6 instead. But that seemed unnecessary with the other PR already open.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130442
base-commit: ee9c8badba2c241620fa684e6d004c13cb764df8
