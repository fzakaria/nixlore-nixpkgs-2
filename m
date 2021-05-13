From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Thu, 13 May 2021 08:06:23 +0000
Message-ID: <111034.c840394832@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-840394832
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-m-joseph I have tried using Linux kernel `5.11.6` but booting doesn't work using default NixOS kernel:
```
<<< NixOS Stage 1 >>>

loading module zfs...
loading module spl...
loading module dm_mod...
running udev...
Starting version 246
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
Gstarting device mapper and LVM...
importing root ZFS pool "rpool"...............................................................
cannot import 'rpool': no such pool available
waiting for device /dev/disk/by-uuid/1234-5678 to appear.......................
mounting rpool/root on /...
mount: mounting rpool/root on /mnt-root/ failed: No such file or directory
retrying...
...(omitted)...
mount: mounting rpool/root on /mnt-root/ failed: No such file or directory
retrying...
An error occurred in stage 1 of the boot process, which must mount the
root filesystem on `/mnt-root' and then start stage 2.  Press one
of the following keys:

  r) to reboot immediately
  *) to ignore the error and continue
```
So it appears booting from the M.2 NVMe does indeed require some modules baked into the kernel.
