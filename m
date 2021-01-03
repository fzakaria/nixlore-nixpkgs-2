From: "rencire" <rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Sun, 03 Jan 2021 20:57:53 +0000
Message-ID: <108348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add  [dkms-hid-nintendo](https://github.com/nicman23/dkms-hid-nintendo) "out-of-tree" kernel module.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - No binary files available; tested with a Nintendo Switch Pro Controller.
  - Added the module to `configuration.nix`.
    - i.e. `boot.extraModulePackages = with config.boot.kernelPackages; [ hid-nintendo ];`
  - Output from `modinfo`:
    ```
    > modinfo hid_nintendo
    filename:       /run/current-system/kernel-modules/lib/modules/5.9.16/extra/hid-nintendo.ko.xz
    description:    Driver for Nintendo Switch Controllers
    author:         Daniel J. Ogorchock <djogorchock@gmail.com>
    license:        GPL
    alias:          hid:b0005g*v0000057Ep00002007
    alias:          hid:b0005g*v0000057Ep00002006
    alias:          hid:b0003g*v0000057Ep0000200E
    alias:          hid:b0005g*v0000057Ep00002009
    alias:          hid:b0003g*v0000057Ep00002009
    depends:        hid,ff-memless,led-class
    retpoline:      Y
    name:           hid_nintendo
    vermagic:       5.9.16 SMP mod_unload
    ```
  - Tested with Nintendo Switch Pro Controller
  - Controller is detected via either USB or Bluetooth.
  - Tested with games that support SDL by remapping the  controller buttons, works fine.
  - Also tested buttons w/ Steam Input; mostly works fine when it is connected.  However, bluetooth sometimes disconnects, but outside scope of this PR. (might be related to https://github.com/ValveSoftware/steam-for-linux/issues/6651)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108348
base-commit: fc2e0709f03fe1d364a43ebc280ee509c3340217
