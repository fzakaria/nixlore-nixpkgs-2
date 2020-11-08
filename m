From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inxi: add pciutils
Date: Sun, 08 Nov 2020 00:05:59 +0000
Message-ID: <103104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103104
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
No pciutils
```
 inxi -G
Graphics:  Message: No Device data found.
           Display: wayland server: X.Org 1.20.8 driver: N/A resolution: 1: 2560x1440~144Hz 2: 1080x1920~60Hz
           3: 1920x1080~60Hz
           OpenGL: renderer: Radeon RX Vega (VEGA10 DRM 3.39.0 5.9.1 LLVM 9.0.1) v: 4.6 Mesa 20.1.9
```
With pciutils
```
inxi -G
Graphics:  Device-1: Intel Xeon E3-1200 v3/4th Gen Core Processor Integrated Graphics driver: i915 v: kernel
           Device-2: Advanced Micro Devices [AMD/ATI] Vega 10 XL/XT [Radeon RX Vega 56/64] driver: amdgpu v: kernel
           Display: wayland server: X.Org 1.20.8 driver: amdgpu note: display driver n/a resolution: 1: 2560x1440~144Hz
           2: 1080x1920~60Hz 3: 1920x1080~60Hz
           OpenGL: renderer: Radeon RX Vega (VEGA10 DRM 3.39.0 5.9.1 LLVM 9.0.1) v: 4.6 Mesa 20.1.9
```
i put pciutils in `recommendedSystemPrograms` instead of `recommendedDisplayInformationPrograms` because inxi -G can also be used in a tty to show devices
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

Idk how to do this since pciutils is hidden under a option

- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103104
base-commit: b305e4dd7e6a68d06796594ce9a746c64d74c388
