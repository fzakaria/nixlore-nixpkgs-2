From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Tue, 07 Feb 2023 15:12:34 +0000
Message-ID: <212762.c1420938595@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1420938595
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you, I opted to not using a dataset for the `/home/` to still continue using `zfs-mount` automount functionality. Switching to legacy seems to be the only way to avoid the race condition.

I think you should be able to use ZFS auto-mount for `/home` as long as you don't add it to the `fileSystems` option in your `configuration.nix`. As far as I understand, it's the latter that makes systemd try to mount the filesystem. So you should use either one or the other: either use ZFS auto-mount, or use systemd to mount it (with the `fileSystems` option).

I think the race condition should only arise when both ZFS and `systemd` try to mount the same filesystem(s) or when a ZFS filesystem is mounted on top of a systemd-mounted one (or vice-versa), except when mounting on top of the root filesystem which should not be an issue (I think).

> Can the automount functionality and using `legacy` mountpoints be mixed freely? I.e. using `legacy` for `/home`.

As far as I know, yes.
