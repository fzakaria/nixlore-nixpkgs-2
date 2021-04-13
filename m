From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] uboot: Init ubootLibretechAC, using buildUBootMesonGXL
Date: Tue, 13 Apr 2021 21:46:35 +0000
Message-ID: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a firmware for the *["La Frite"](https://libre.computer/products/boards/aml-s805x-ac/)* SBC from Libre Computer.

Though, I will say: **the firmware files from upstream are as supported and as good as these**.

This is because the vendor (Libre Computer) uses mainline U-Boot to build their firmware files. Adding support for the *La Frite* SBC was done mainly as an exercise to provide buildUBootMesonGXL to help other users introduce GXL Amlogic boards.

This builds on top of a WIP branch built on top of #101454. The idea being to exercise the new Amlogic U-Boot build infra with a board I can test with.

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

Additionally:

 - Booted using pyamlusb
 - Booted from eMMC
 - Booted from SPI

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119371
base-commit: d7f66d47c7d7674ebb64fbfe11f79a406524d4ff
