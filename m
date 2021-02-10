From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Wed, 10 Feb 2021 20:58:46 +0000
Message-ID: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NixOS currently has a few bootloader "builders":
* generations-dir
* generic-extlinux-compatible
* grub
* init-script
* raspberrypi
* systemd-boot

The `raspberrypi` option, itself, has multiple different bootloader builders that you choose from:
* raspberry-pi-builder
  * just drops a config.txt, kernel, initrd and an `old` dir with old generation kernel/initrd
* u-boot
  * drops the version-appropriate u-boot binary to /boot
  * drops the rpi firmware files to /boot
  * calls the `generic-extlinux-compatible` bootloader builder which in turn drops extlinux-compatible files and dir structures.

The u-boot scenario is more ideal because the user has a chance to choose a different generation to boot, including kernel and initrd. Without u-boot, the user must manually intervene and edit the sd card to switch to an old generation.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/112677
base-commit: ff13163e3fd5283d997d11fac04061f243d93f7c
