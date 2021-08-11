From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Wed, 11 Aug 2021 17:56:49 +0000
Message-ID: <131118.c897031565@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-897031565
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m just tested this again:
```
$ sudo zfs destroy -r bpool/backup/myhost
$ sudo zfs create -o mountpoint=none bpool/backup/myhost
$ zfs list | grep myhost
bpool/backup/myhost                                       96K  1.96T       96K  none
$ zfs list -t snapshot | grep myhost
$ zfs allow bpool/backup
---- Permissions on bpool/backup -------------------------------------
Local+Descendent permissions:
        user zfs bookmark,compression,create,destroy,hold,mount,mountpoint,receive,rollback,send,snapshot
$ ls -l /dev/zfs
crw-rw-rw- 1 root root 10, 249 Aug  8 12:44 /dev/zfs
$ cat /tmp/file | zfs receive -u -v -s -F bpool/backup/myhost/safe; echo $?
receiving full stream of rpool/safe@autosnap_2021-07-31_11:51:49_monthly into bpool/backup/myhost/safe@autosnap_2021-07-31_11:51:49_monthly
received 16.7K stream in 2 seconds (8.33K/sec)
receiving full stream of rpool/safe/root@autosnap_2021-07-31_11:51:49_monthly into bpool/backup/myhost/safe/root@autosnap_2021-07-31_11:51:49_monthly
received 103M stream in 2 seconds (51.4M/sec)
1
$ zfs list | grep myhost
bpool/backup/myhost                                      108M  1.96T       96K  none
bpool/backup/myhost/safe                                 108M  1.96T      168K  none
bpool/backup/myhost/safe/root                            108M  1.96T      108M  legacy
$ zfs list -t snapshot | grep myhost
bpool/backup/myhost/safe@autosnap_2021-07-31_11:51:49_monthly            0B      -      168K  -
bpool/backup/myhost/safe/root@autosnap_2021-07-31_11:51:49_monthly       0B      -      108M  -
```
I'm using `-wR` on encrypted dataset, maybe `zfs receive` can't handle it correctly or something.
