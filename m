From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 16 Oct 2023 18:08:53 +0000
Message-ID: <241534.c1765019642@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1765019642
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that's very helpful.

I'm actually booting from a SSD drive via USB (and using a ZFS / ephemeral setup as well), so it looks a bit different for me:

```
$ lsblk
NAME   MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda      8:0    0 223.6G  0 disk 
├─sda1   8:1    0  1023M  0 part /boot
├─sda2   8:2    0     8G  0 part [SWAP]
└─sda3   8:3    0 214.6G  0 part 
zram0  253:0    0   1.8G  0 disk [SWAP]
```

But, looking at the nix files you linked, it looks like the stuff from the 'old' boot setup is sitting in my `/boot/` (which is defined as a `fileSystems` entry in `hardware-configuration.nix`):

```
ls /boot
bcm2710-rpi-2-b.dtb       bcm2710-rpi-zero-2.dtb    bcm2711-rpi-cm4.dtb       bcm2837-rpi-3-b.dtb       bcm2838-rpi-4-b.dtb  config.txt    fixup4db.dat  fixup_db.dat  kernel.img      old           start4x.elf   start_x.elf
bcm2710-rpi-3-b.dtb       bcm2710-rpi-zero-2-w.dtb  bcm2711-rpi-cm4-io.dtb    bcm2837-rpi-3-b-plus.dtb  bootcode.bin         extlinux      fixup4x.dat   fixup_x.dat   kernel.img.bak  start4cd.elf  start_cd.elf
bcm2710-rpi-3-b-plus.dtb  bcm2711-rpi-400.dtb       bcm2711-rpi-cm4s.dtb      bcm2837-rpi-cm3.dtb       cmdline.txt          fixup4cd.dat  fixup_cd.dat  initrd        nixos           start4db.elf  start_db.elf
bcm2710-rpi-cm3.dtb       bcm2711-rpi-4-b.dtb       bcm2837-rpi-3-a-plus.dtb  bcm2837-rpi-zero-2.dtb    cmdline.txt.bak      fixup4.dat    fixup.dat     initrd.bak    nixos-init      start4.elf    start.elf
```

So I think if I do follow the script in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L22 I should just splat all these files into `/boot` (and update `config.txt`)?
