From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Tue, 16 Feb 2021 22:42:47 +0000
Message-ID: <113343.c780164992@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-780164992
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Manual Migration

```
[root@nas:~]# nix run nixpkgs.ipfs-migrator -c sudo -u ipfs IPFS_PATH=/var/lib/ipfs/ fs-repo-migrations
Found fs-repo version 7 at /var/lib/ipfs/
Do you want to upgrade this to version 10? [y/n] y
===> Running migration 7 to 8...
applying 7-to-8 repo migration
locking repo at "/var/lib/ipfs/"
  - verifying version is '7'
> Upgrading config to new format
updated version file
===> Migration 7 to 8 succeeded!
===> Running migration 8 to 9...
applying 8-to-9 repo migration
updated version file
===> Migration 8 to 9 succeeded!
===> Running migration 9 to 10...
applying 9-to-10 repo migration
locking repo at "/var/lib/ipfs/"
  - verifying version is '9'
> Upgrading config to new format
updated version file
===> Migration 9 to 10 succeeded!
```

When i run it again, nothing happens.

```
[root@nas:~]# nix run nixpkgs.ipfs-migrator -c sudo -u ipfs IPFS_PATH=/var/lib/ipfs/ fs-repo-migrations
ipfs migration: already at target version number
```

So we might just put it in a systemd service that runs every time before IPFS starts.

But it might break and lead to data loss. That would be very bad! It is advised to backup before doing this.

So it has to be discussed if we do such dangerous operations on peoples data automatically or just document how to do it manually.
