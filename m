From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Sun, 31 Oct 2021 11:42:12 +0000
Message-ID: <143981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fido2Luks allows you to unlock a LUKS partition using a SHA256-HMAC handshake. For devices that require a pin number (Trezor, Yubikey, Nitrokey?) this can prove difficult to operate. Therefore, I made a change that allows people to set `boot.initrd.luks.devices.<name>.fido2.requiresPin` as mentioned in the issue here: https://github.com/NixOS/nixpkgs/issues/141824#issue-1027903851

Due to issues with fido2luks requiring a working TTY (which isn't available in initrd), and with files being the only other option to supply a pin to fido2luks non-interactively (source: https://github.com/shimunn/fido2luks/issues/14#issuecomment-683430118), I used named pipes and in-memory variables (which I delete instantly after they have been used).

**This is according to my knowledge and experience the safest way to approach pin-based FIDO2 authentication on fully encrypted disks, and no harm was intended with this change.**

For people that use fido2luks already and have it working, nothing will change, as the default value to `requiresPin` will be false, which will make sure the behavior will not change for existing users.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143981
base-commit: 806535d54f4cbfa5222b8b4eba55f99fc7a6d8c0
