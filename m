From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Thu, 26 Jan 2023 13:43:47 +0000
Message-ID: <212762.c1405025893@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1405025893
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be unrelated, but the first thing I would try would be to do the following:

```bash
$ zfs set mountpoint=legacy zroot/root/home
```

Otherwise, it might be possible that /home is trying to be mounted by both systemd and zfs during boot.

I usually recommend disabling zfs's auto-mount functionality (by setting `mountpoint=legacy` on all ZFS filesystems that you want to mount during boot) and using systemd exclusively to auto-mount filesystems during boot (using NixOS's `fileSystems` config option). The reason is that systemd can correctly mount filesystems in their proper order when you have a mix of ZFS and non-ZFS filesystems.

If that alone doesn't fix it, I would try the following:

1. Login as root
2. Log out all other users
3. Run `umount /home` a few times (until umount complains "not mounted")
4. Make sure that /home is not mounted by running `grep home /proc/mounts` and verifying that the output of that command is empty
5. Check to see if there are files/directories in /home, including hidden files (e.g. try `ls -la /home`, for instance)

If there are any files or directories in /home at this point, these files/directories are in your root filesystem rather than your home filesystem, so you should move them out of the way, mount /home and then move them back into their place.
