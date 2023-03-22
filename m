From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 12:51:31 +0000
Message-ID: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I've noticed that the hostapd module is quite outdated and was in need of some love. This PR tries to make the hostapd module ready for modern AP setups, WiFi 6, multi-AP functionality and other things outlined below. Later I noticed that #49171 existed but was recently closed as dead, but this PR implements all of that and more.

At this point this is basically a full rewrite of this module, which is a breaking change and was necessary to properly expose the useful parts of hostapd's config. The necessary changes for users of this module are very limited (move to correct interface attrset, refactor use of wpaPassword -> saePasswords).

Since this is my first contribution I'm unsure whether a renaming notice or something like that would be required or preferred in that case. I'm happy to receive any suggestions update this PR accordingly.

The notable module changes are:

- `hostapd` is now started with additional systemd sandbox/hardening options
- A single-daemon can now manage multiple distinct interfaces, which is why all configuration had to be moved into `services.hostapd.interfaces` (similar to what #49171 tried to accomplish)
- By default WPA3-SAE will be used, but WPA2 and WPA3-SAE-TRANSITION are supported, too
- Added `passwordFile`-like options for WPA and SAE which closes #24288.
- Structure new configuration by major wifi versions (WiFi 5,6,7) and expose relevant options in the module.
- Add options to support MAC ACL allow/deny lists
- Include proper documentation for each option.
- Removes `with lib;` usage as per #208242.

I considered implementing this in the `settings`-style which seems to be preferred, but due to hostap's very unconventional config format (ini-like but sometimes order-dependent, without categories and special value formats) I opted against for now. It seems like an unproportional amount of work to make sure it stays compatible with their config format.

A second commit enables new stable features such as WiFi6 and structures the .config for the hostapd package.
These changes are important to support modern APs configurations and WiFi 6. Short overview:

- CONFIG_IEEE80211AX support (WiFi6)
- CONFIG_SAE_PK (pubkey authenticated WPA3, important for open APs)
- CONFIG_DRIVER_NONE (standalone RADIUS server)
- CONFIG_OCV (Operating Channel Validation)
- Enable epoll on linux systems
- Remove deprecated TKIP support
- Fix misspelling (CONFIG_INTERNETWORKING != CONFIG_INTERWORKING)
- The .config was restructured into sections to reflect the
  upstream defconfig order and for easier updating in the future

The third and last commit enables WPA3-SAE-PK in wpa_supplicant, which is currently missing.
For completeness, CONFIG_IEEE80211AX is also added to the list of enabled options.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222536
base-commit: 5a233eee5492d193a274f768b3e96211a2a025f4
