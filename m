From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chrysalis: Expose udev rules
Date: Fri, 13 Aug 2021 12:40:33 +0000
Message-ID: <133761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133761
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Chrysalis is an interface to modify the firmware of Kaleidoscope based keyboards (mostly [keyboardio](https://shop.keyboard.io/) products. In order to be able to access the device without being `root`, it comes with [some udev rules](https://github.com/keyboardio/Kaleidoscope/blob/bbcdff6f67bdf821d0fb39d5cb348e5224c898e5/etc/60-kaleidoscope.rules). This patch exposes those rules to the output path, so they can easily be used with:
```
services.udev.packages = [ pkgs.chrysalis ];
```
I had to switch from using `appimageTools.wrapType2` to `appimageTools.wrapAppImage` since I couldn't figure out a way to easily access the archive contents on the former one.

I tried this with an Keyboardio Atreus keyboard on NixOS and was able to use the application on a regular user.

cc @herrwiese as the maintainer (thanks for packaging this!).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133761
base-commit: 5fc7992364b278e2aa93914a6adccffefcf2ed67
