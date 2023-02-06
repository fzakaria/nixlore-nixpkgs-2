From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Mon, 06 Feb 2023 12:53:14 +0000
Message-ID: <214871.c1419033968@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1419033968
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was this `dmesg` taken just before you were forced to reboot, e.g. when those processes were running at 100% cpu?

Yes, when writing the Issue, 10mins before reboot.
> Finally, I would also check whether the SSDs have available firmware updates

Fresh out of the box, bought 3 months ago, would surprise me, but will do anyways, thx! Just to reiterate in case of bad wording from me: No space is actually full... I can still write files, upload to Nextcloud, etc.

> Since you mentioned that you cannot complete a `nixos-rebuild switch`

After reboot, I have zero problems completing `nixos-rebuild switch`. Which is the weird part. It's was fine for today... But once after some runtime..

>  4. Running `smartctl -t long /dev/nvme...`

Thx, will do! It's a 24/7 running server, so it doesn't matter if it's an hours long test...

> 5. Running `strace -p <pid of nscd process>`

Awesome tip, thx. Will do and report back the next time it happens.

>  I'm not familiar with that way of configuring grub

I'm a complete Nix noob and went with the most official documentation I could find. If there is another way to configure ZFS Mirror boot drives (including EFI being mirrored by a cp command) with encrypted root, then pls link it and I'll try that instead. I'm in love with the idea of  declarative way of configuring a system and really want to make NixOS work.

edit: I recall during install the docs instructing the user to disable disk cache... I wonder if that has a hand in this, since this is something that felt particularly weird when compared to installing a normal Linux distro, gotta find that quote real quick...

Here it is, probably unrelated though... from https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS/3-system-configuration.html
>Disable cache, stale cache will prevent system from booting:
```
mkdir -p /mnt/etc/zfs/
rm -f /mnt/etc/zfs/zpool.cache
touch /mnt/etc/zfs/zpool.cache
chmod a-w /mnt/etc/zfs/zpool.cache
chattr +i /mnt/etc/zfs/zpool.cache
```
