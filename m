From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot entries broken, ignoring generation 'None'
Date: Mon, 28 Feb 2022 07:52:09 +0000
Message-ID: <159623.c1053980859@nixpkgs.nixlore.dev>
In-Reply-To: <159623@nixpkgs.nixlore.dev>
References: <159623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159623#issuecomment-1053980859
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started with that. I deleted all the new « wrong » generations but couldn’t get `nixos-rebuild` switch to create a boot entry.

The real problem was my boot partition was full. I tried to extend it with gparted but there’s a [bug](https://unix.stackexchange.com/a/366182) where it can’t extend fat32 partitions who’s size is <256Mb… So I created another partition and copied files over there, deleted the old partition, created a new one bigger and copied back everything. I then tried to [reinstall the bootloader](https://nixos.wiki/wiki/Bootloader). But that wasn’t enough. I needed to update `/etc/fstab` too. That only worked by [chrooting](https://nixos.wiki/wiki/Change_root) and then editing the `fstab` manually to point to the new UUID. Phew
I’m on generation 135 now with a boot entry.
