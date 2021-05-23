From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openvpn: 2.5.0 -> 2.5.2, openvpn_24: 2.4.9 -> 2.4.11
Date: Sun, 23 May 2021 13:56:30 +0000
Message-ID: <124154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124154
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes CVE-2020-15078.
https://community.openvpn.net/openvpn/wiki/CVE-2020-15078

fixes https://github.com/NixOS/nixpkgs/issues/124659 and fixes https://github.com/NixOS/nixpkgs/issues/124660

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-nm
- libsForQt514.plasma-nm

  1 package failed to build:

- openvpn-auth-ldap

  11 packages built:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- crowbar
- networkmanager-openvpn (gnome.networkmanager-openvpn ,networkmanager_openvpn)
- plasma-nm (libsForQt5.plasma-nm)
- openvpn
- protonvpn-cli
- protonvpn-gui

The build failure for openvpn-auth-ldap is not introduced by this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124154
base-commit: af2bc35cce56f9d3f0ebf122f547e7993d3a7b2f
