From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Fri, 21 May 2021 17:51:26 +0000
Message-ID: <111034.c846134037@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-846134037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-m-joseph I have tried using Linux kernel `5.11.6` but booting doesn't work using default NixOS kernel:

> loading module zfs...
> loading module spl...
> loading module dm_mod...
> running udev...

Correct; you need both:

* the patch (included in 5.11.4+ and 5.10.17+)

and 

* either (a) `nvme.ko` in your initrd or (b) a kernel built with `CONFIG_BLK_DEV_NVME=y`

> So it appears booting from the M.2 NVMe does indeed require some modules baked into the kernel.

Or you can just put the kernel module in your initrd if you don't want to recompile the kernel.  This true with all boot devices (including emmc, sd card, usb, etc)... the block device driver for your root filesystem always needs to be either compiled-in or else have its module included in the initrd.
