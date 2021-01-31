From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] system/boot: add includeDefaultModules option
Date: Sun, 31 Jan 2021 12:02:30 +0000
Message-ID: <111452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111452
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am trying to build NixOS for Raspberry Pi 3 with `boot.kernelPackages = pkgs.linuxPackages_rpi3` (this is needed to support dt overlays and Python GPIO libraries as the mainline kernel doesn't support these yet).

It turns out that `linuxPackages_rpi3` doesn't come with a lot of kernel modules that are added by NixOS configuration by default (see below for a detailed list of missing modules [1]). This means that the NixOS build fails with the following error:
```
root module: ahci
modprobe: FATAL: Module ahci not found in directory /nix/store/cirrb8rzsqsc91l9mwyglxqik2ia3vzk-linux-5.4.79-1.20201201-modules/lib/modules/5.4.79
```
This change allows us to omit the default modules and add just those that are provided by the platform-specific list of supported kernel modules.

###### Things done

I have built an SD image with this change and verified that it boots on a Raspberry Pi 3B (I was able to ssh into it and run my regular services on it).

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

[1] The list of missing modules in the RPi3 kernel:
```
ahci
sata_nv
sata_via
sata_sis
sata_uli
ata_piix
pata_marvell
uhci_hcd
ehci_pci
ohci_pci
xhci_pci
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111452
base-commit: d7f6cb105704068eae49a048a11030f849fdf44a
