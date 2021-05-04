From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] installer images: Add available modules to stage-1 on ARM platforms
Date: Tue, 04 May 2021 17:29:55 +0000
Message-ID: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See relevant PRs

 - ~~#119974~~
 - #121450

###### Motivation for this change

There are two main classes of modules this adds:

 - graphics enablement
 - storage enablement

Graphics is to give end-users feedback about the current boot. If and when things fail in stage-1, it is helpful for users.

Storage is to allow loading stage-2! All of the additions here are for USB support in stage-1. This allows using a USB drive to write either of the "SD" image or the UEFI iso installer.

This was tested on

 - Pinebook (A64)
 - Pine A64-LTS
 - Raspberry Pi 3B
 - Raspberry Pi 4B
 - Libre Computer AML-S805X-AC (La Frite)

Special note:

 - Pinebook Pro (the UEFI iso seems to break rockchipdrm or something else in the display chain, SD image on USB works fine)
 - Orange Pi PC (armv7l)

Testing, for aarch64 included installing from the UEFI iso (except for the Pinebook Pro).

Testing, for armv7l was limited to running the UEFI iso. Installing requires a complete native build due to the lack of native compilation.

**But... how were the images built?**

Using this commit (branch tip might move), which includes some cross-compilation fixes:

 - https://github.com/samueldr/nixpkgs/commit/b2a67fa784c819b15e21e0072842f564f67964ec

Using my recently refactored ["cross-system" repo](https://github.com/samueldr/cross-system).
```
 # Assuming <nixpkgs> is correct, or `--arg pkgs` is given
 $ nix-build -A aarch64-linux -A armv7l-linux
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121720
base-commit: 385dc32fa80130b4506f368dddc748b901213cca
