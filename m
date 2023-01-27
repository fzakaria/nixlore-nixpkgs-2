From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Fri, 27 Jan 2023 14:29:14 +0000
Message-ID: <212762.c1406580566@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1406580566
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did this during my debugging, the issue is an empty user directory in /home. E.g. /home/nialov. 

> But the directory is created again during a new reboot.

I think this issue that you mentioned is known: https://github.com/NixOS/nixpkgs/issues/6481

However, judging from the following systemd message from your log, this should not be preventing `/home` from being mounted by systemd:

```
Jan 14 09:37:46 nixos-desktop systemd[1]: home.mount: Directory /home to mount over is not empty, mounting anyway.
```

The failure seems to come from the `zfs-mount.service` unit, which indicates that it's ZFS's auto-mount functionality which is failing.

I think changing the `mountpoint` property to `legacy` would work around this problem, by preventing ZFS from racing with systemd in mounting ZFS filesystems during boot.

Alternatively (i.e. if you prefer ZFS to mount the filesystem instead of systemd), you could try removing `/home` from `fileSystems` in the NixOS configuration instead of setting `mountpoint` to `legacy`.

However, generally speaking I recommend using systemd to mount ZFS filesystems due to systemd being aware of non-ZFS filesystems and thus being able to mount all filesystems in their proper order.
