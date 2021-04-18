From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: Remove CONFIG_BLK_DEV_RAM=y (remove /dev/ram* devices)
Date: Sun, 18 Apr 2021 04:07:40 +0000
Message-ID: <119770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119770
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option CONFIG_BLK_DEV_RAM allows to use portions of the system RAM as block devices. It was configured to 'y' (built-in, therefore not unloadable or reconfigurable) and created 16 4MB RAM disks which, to my knowledge, currently have no purpose in NixOS.

Removing the option restores it to it's default value of 'm', which enables it to be loaded at runtime (which is also required to be able to change it's configuration without rebuilding the kernel).

I cannot find any use of the the `/dev/ram*` devices throughout the NixOS codebase, and given that size and count are left unconfigured I'm pretty sure this is a relic of a very old kernel configuration.

The documentation mentions "It is usually used to load and store a copy of a minimal root file system off of a floppy into RAM during the initial install of Linux." but I'm very sure we are *not* loading our initrd into a 4MB BD :grin: 

###### Motivation for the change

I was using `fdisk -l`, wondered for the 42th time where all the ramdisks came from and decided to find out.
Apparently [Ubuntu had the same problem once](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1593293).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/marvin opt-in
/status awaiting_reviewer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119770
base-commit: b2f2d04f01b3de3abad0dd9bc48ad7a3ee32bbc6
