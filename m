From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sun, 31 Jan 2021 09:38:12 +0000
Message-ID: <109094.c770354182@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-770354182
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this change with [nixos-shell](https://github.com/Mic92/nixos-shell) using the following
> NixOS configuration:
>
> ```
> { pkgs, ... }: {}
> ```
>
> ```
> <<< NixOS Stage 1 >>>
> 
> loading module virtio_balloon...
> loading module virtio_console...
> loading module virtio_rng...
> loading module dm_mod...
> running udev...
> Starting version 247
> kbd_mode: KDSKBMODE: Inappropriate ioctl for device
> starting device mapper and LVM...
> hwclock: settimeofday: Invalid argument
> checking /dev/vda...
> fsck (busybox 1.32.1)
> [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
> /dev/vda: clean, 241/33554432 files, 2391411/134217728 blocks
> mounting /dev/vda on /...
> [    1.096673] EXT4-fs (vda): Cannot load crc32c driver.
> mount: mounting /dev/vda on /mnt-root/ failed: No such file or directory
> 
> An error occurred in stage 1 of the boot process, which must mount the
> root filesystem on `/mnt-root' and then start stage 2.  Press one
> of the following keys:
> 
>   r) to reboot immediately
>   *) to ignore the error and continue
> ```
Which version did you try? It was quite broken in between, can you retry from the latest version of this pr?
(the current version as of this writing does yield the same modules on my system closure as building from master, so it *should* work)

**edit:** ah I think I know what the issue is..
