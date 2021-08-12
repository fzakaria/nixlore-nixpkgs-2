From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Thu, 12 Aug 2021 10:21:08 +0000
Message-ID: <131118.c897521205@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-897521205
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m my setup looks something like this:

```bash
#!/usr/bin/env bash
sudo fallocate -l 128M /tmp/opool.zfs
sudo fallocate -l 128M /tmp/bpool.zfs

echo -e "passwd12345\npasswd12345" | sudo zpool create -f \
    -O atime=off -O xattr=sa -O acltype=posixacl \
    -O encryption=on \
    -O keyformat=passphrase \
    -O mountpoint=none \
    opool \
    /tmp/opool.zfs

sudo zpool create -f \
    -O atime=off -O xattr=sa -O acltype=posixacl \
    -O mountpoint=none \
    bpool \
    /tmp/bpool.zfs

origin=opool/safe
backup=bpool/backup

sudo zfs create -o mountpoint=none $origin
sudo zfs create -o mountpoint=legacy $origin/root
sudo zfs snapshot -r $origin@snap

sudo zfs create -o mountpoint=none $backup

sudo zfs allow $(whoami) compression,create,destroy,mount,mountpoint,receive,rollback,send,snapshot,bookmark,hold $backup

sudo zfs send -vwR $origin@snap | zfs recv -uvsF $backup/myhost
echo errno=$?

zfs list -t all -o name | grep $backup

sudo zpool destroy opool
sudo zpool destroy bpool

sudo rm /tmp/opool.zfs
sudo rm /tmp/bpool.zfs

```

```
$ sudo bash ./test.sh
full send of opool/safe@snap estimated size is 49.6K
full send of opool/safe/root@snap estimated size is 49.6K
total estimated size is 99.2K
receiving full stream of opool/safe@snap into bpool/backup/myhost@snap
received 16.7K stream in 1 seconds (16.7K/sec)
receiving full stream of opool/safe/root@snap into bpool/backup/myhost/root@snap
received 16.7K stream in 1 seconds (16.7K/sec)
errno=0
bpool/backup
bpool/backup/myhost
bpool/backup/myhost@snap
bpool/backup/myhost/root
bpool/backup/myhost/root@snap
$ bash ./test.sh
full send of opool/safe@snap estimated size is 49.6K
full send of opool/safe/root@snap estimated size is 49.6K
total estimated size is 99.2K
receiving full stream of opool/safe@snap into bpool/backup/myhost@snap
received 16.7K stream in 1 seconds (16.7K/sec)
receiving full stream of opool/safe/root@snap into bpool/backup/myhost/root@snap
received 16.7K stream in 1 seconds (16.7K/sec)
errno=1
bpool/backup
bpool/backup/myhost
bpool/backup/myhost@snap
bpool/backup/myhost/root
bpool/backup/myhost/root@snap
```
