From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcadapter-oc-kmod: init at 1.4
Date: Fri, 04 Dec 2020 18:00:18 +0000
Message-ID: <105899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105899
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a simple kernel module which "overclocks" the polling rate for certain GameCube-controller-to-USB adapters.

Tested locally using 4-port Mayflash adapter (requires https://github.com/NixOS/nixpkgs/pull/105749), was able to overclock adapter to 1kHz (up from default 125Hz) via
```nix
  boot.extraModulePackages = [
    pkgs.linuxPackages.gcadapter-oc-kmod
  ];
```
and `sudo modprobe gcadapter_oc`.

dmesg output:
```
[  117.494116] gcadapter_oc: Adapter connected
[  117.494119] gcadapter_oc: bInterval value of endpoint 0x81 set to 1.
[  117.494120] gcadapter_oc: bInterval value of endpoint 0x02 set to 1.
```
###### Motivation for this change

"Overclocking your GCC to USB Adapter"
https://docs.google.com/document/d/1cQ3pbKZm_yUtcLK9ZIXyPzVbTJkvnfxKIyvuFMwzWe0

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105899
base-commit: c14f14eeaf919c914e4dec2ce485a5bdc8dd4fec
