From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 11:24:47 +0000
Message-ID: <161788.c1114209101@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114209101
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed the system with UEFI and tried booting from the disk, but the screen gets no signal and turns off. I have not even seen the boot manager.

The GIGABYTE Z390 UD BIOS (version F6) menu shows "Linux Boot Manager" and "UEFI OS" as options and they actually boots the system. Might not be related to the new installer. Have used BIOS before with GRUB.

Can someone test booting an installed system with UEFI? Does it work when selecting the disk instead of an "Linux" option that is detected?

I also had SWAP enabled (with hibernation) on an install with LUKS. The partition was created, but the config. uses `device = "/dev/disk/by-uuid/";` which fails to mount. I displayed the UUID with `blkid` and added it to the config, now it gets mounted. So there is an issue with SWAP partitions on LUKS.
