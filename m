From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Fri, 27 Jan 2023 08:07:52 +0000
Message-ID: <212762.c1406151116@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1406151116
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be unrelated, but the first thing I would try would be to do the following:
> 
> ```shell
> $ zfs set mountpoint=legacy zroot/root/home
> ```
> 
> Otherwise, it might be possible that /home is trying to be mounted by both systemd and zfs during boot.
> 
> I usually recommend disabling zfs's auto-mount functionality (by setting `mountpoint=legacy` on all ZFS filesystems that you want to mount during boot) and using systemd exclusively to auto-mount filesystems during boot (using NixOS's `fileSystems` config option). The reason is that systemd can correctly mount filesystems in their proper order when you have a mix of ZFS and non-ZFS filesystems.

I am unable to test if this would work currently. Will get back to it later hopefully. 

However, I am also interested if these are issues `nix-community/disko` should take into account when giving examples or guidance on creating a partition layout? (@mic92 @Lassulus ). Understandably, partitioning can be complex enough that not all cases or invalid layouts can be explored, so sorry for the tag if this is out-of-scope of `disko`.

> 
> If that alone doesn't fix it, I would try the following:
> 
>     1. Login as root
> 
>     2. Log out all other users
> 
>     3. Run `umount /home` a few times (until umount complains "not mounted")
> 
>     4. Make sure that /home is not mounted by running `grep home /proc/mounts` and verifying that the output of that command is empty
> 
>     5. Check to see if there are files/directories in /home, including hidden files (e.g. try `ls -la /home`, for instance)
> 
> 
> If there are any files or directories in /home at this point, these files/directories are in your root filesystem rather than your home filesystem, so you should move them out of the way, mount /home and then move them back into their place.

I did this during my debugging, the issue is an empty user directory in `/home`. E.g. `/home/nialov`. No other files seem to exist that would conflict with the `/home` mount. Deleting that directory makes the mount succeed as expected. But the directory is created again during a new reboot. If the `systemd` service that creates that directory could be known, I suppose it could be modified by the user to not create that directory or wait for the `zfs-mount` service etc.
