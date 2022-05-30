From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 06:13:16 +0000
Message-ID: <175128.rc884451585@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884436286@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884436286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884451585
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,54 @@
> [...]
> +the `dd` utility to write the image to the USB flash drive:
> +
> +```ShellSession
> +sudo umount /dev/sdX*
> +sudo dd if=<path-to-image> of=/dev/sdX bs=4M
> +```
> +
> +Be careful to replace `sdX` with the correct device! You can use the `lsblk`

not sure how to move it up. having the output there would add a lot of clutter

should we just start with the task to find the right disk and explain the process in more detail?

on my system:

```
[davidak@gaming:~/code/nixpkgs]$ lsblk
NAME        MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda           8:0    0 465.8G  0 disk 
├─sda1        8:1    0     8G  0 part [SWAP]
└─sda2        8:2    0 457.8G  0 part /nix/store
                                      /
sdb           8:16   1   3.7G  0 disk 
├─sdb1        8:17   1   2.2G  0 part 
└─sdb2        8:18   1     3M  0 part 
nvme0n1     259:0    0 931.5G  0 disk 
├─nvme0n1p1 259:1    0   512M  0 part 
├─nvme0n1p2 259:2    0 896.6G  0 part 
└─nvme0n1p3 259:3    0  34.4G  0 part
```
