From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-vm-with-bootloader` does not share the host's nix store properly
Date: Sat, 26 Jun 2021 16:00:07 +0000
Message-ID: <128216.c869022359@nixpkgs.nixlore.dev>
In-Reply-To: <128216@nixpkgs.nixlore.dev>
References: <128216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128216#issuecomment-869022359
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem lies within [qemu-vm.nix](https://github.com/NixOS/nixpkgs/blob/cedcf2565c6b982d703d67455199b09a3d905d86/nixos/modules/virtualisation/qemu-vm.nix), specifically https://github.com/NixOS/nixpkgs/blob/cedcf2565c6b982d703d67455199b09a3d905d86/nixos/modules/virtualisation/qemu-vm.nix#L629-L633 we add a `regInfo` kernel parameter when doing `build-vm` (but not `build-vm-with-bootloader`); this is then parsed on boot at
https://github.com/NixOS/nixpkgs/blob/cedcf2565c6b982d703d67455199b09a3d905d86/nixos/modules/virtualisation/qemu-vm.nix#L599-L611 in order to seed the vm's nix db.

However, this only works when booting directly, as it adds a kernel parameter directly to the qemu options.

---

It seems that if we want something similar for when running with a bootloader, we need to do some similar indirection via the bootdisk that is created https://github.com/NixOS/nixpkgs/blob/cedcf2565c6b982d703d67455199b09a3d905d86/nixos/modules/virtualisation/qemu-vm.nix#L176.

Since we have an actual filesystem we can use, I initially tried recording the `regInfo` in a file in the boot disk and then reading it out in `postBootCommands`. Unfortunately this runs too early, and the fs is not yet mounted.

I then did the analogue of the non-bootloader case by editing the `/boot/loader/entries/...` file, which works but feels rather un-robust. (https://github.com/brprice/nixpkgs/tree/brprice/vm-nix-db-sed) I'm not particularly happy with this approach as it relies on guessing the correct bootloader file to edit, I have no idea if it would work with both grub and systemd-boot etc.
