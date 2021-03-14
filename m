From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Properly disable zfs by default
Date: Sun, 14 Mar 2021 01:26:16 +0000
Message-ID: <99386.c798813567@nixpkgs.nixlore.dev>
In-Reply-To: <99386@nixpkgs.nixlore.dev>
References: <99386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99386#issuecomment-798813567
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this is the proper change or if this breaks peoples system.

It seems it is now required to set `boot.initrd.supportedFilesystems = ["zfs"]`, otherwise Grub says "unknown filesystem". Probably `boot.loader.grub.zfsSupport = true` would also work. At least in 20.09 it was enough to set `boot.supportedFilesystems = ["zfs"]` (i.e. non-initrd option), as the wiki says https://nixos.wiki/wiki/NixOS_on_ZFS#How_to_use_it .

Not sure if improvements can be easily made here, but detecting automatically if `filesystems` contain zfs entry would make installation much easier.
