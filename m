From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delayed failure with minimal config following official docs: /boot/efi: mount(2) system call failed: No space left on device
Date: Mon, 06 Feb 2023 13:28:42 +0000
Message-ID: <214871.c1419083608@nixpkgs.nixlore.dev>
In-Reply-To: <214871@nixpkgs.nixlore.dev>
References: <214871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214871#issuecomment-1419083608
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edit: I recall during install the docs instructing the user to disable disk cache... I wonder if that has a hand in this, since this is something that felt particularly weird when compared to installing a normal Linux distro, gotta find that quote real quick...
> 
> Here it is, probably unrelated though... from https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS/3-system-configuration.html
> 
> > Disable cache, stale cache will prevent system from booting:
> 
> ```
> mkdir -p /mnt/etc/zfs/
> rm -f /mnt/etc/zfs/zpool.cache
> touch /mnt/etc/zfs/zpool.cache
> chmod a-w /mnt/etc/zfs/zpool.cache
> chattr +i /mnt/etc/zfs/zpool.cache
> ```

Yes... I am not sure, but this might indeed be an issue. It is not necessary to do that at all, and the `chattr +i` might be preventing ZFS from writing to that file (perhaps even locking up your system?).

In case this is a problem, I would suggest simply doing `chattr -i /etc/zfs/zpool.cache` and then rebooting to repair your currently installed system.

What was really necessary to do after the installation to make the system boot is to do `zpool export bpool` and `zpool export rpool`. That would have been enough to make the system boot.
