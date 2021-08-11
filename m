From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Wed, 11 Aug 2021 21:07:12 +0000
Message-ID: <131118.c897153012@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-897153012
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu, indeed it looks like this 2015 bug https://github.com/openzfs/zfs/issues/3479 (closed by inactivity, not by a fix). But I cannot reproduce it. Putting clones in the mix seems [prone to bug](https://stackoverflow.com/a/65627689). But this is out of my knowledge zone for me to say. This said, the fact that your still getting this error by invoking `zfs` manually let me think that it's not related to NixOS' `syncoid` module.

Here's what I've tried to reproduce your exit code `1`, but to no avail:
```
#!/bin/sh -eux
origin=oignon/test-origin
clones=oignon/test-clones
backup=off2/julm/backup/test-clones

zfs destroy -R $origin || true
zfs destroy -R $clones || true
zfs destroy -R $backup || true

zfs create $origin
zfs create -V 1G $origin/d0
zfs snapshot $origin/d0@snap

zfs create $clones
zfs clone $origin/d0@snap $clones/d0
zfs clone $origin/d0@snap $clones/d1
zfs promote $clones/d0
zfs destroy -r $origin/d0
#zfs create -V 1G $clones/d2

zfs snapshot -r $clones@snap1
zfs send -vwR $clones@snap1 | zfs recv -uvF $backup
echo errno=$?

zfs snapshot -r $clones@snap2
zfs send -vwR -i $clones@snap1 $clones@snap2 | zfs recv -uvF $backup
echo errno=$?

zfs list -t all -o name,origin,clones | grep test-clones
```

```
+ origin=oignon/test-origin
+ clones=oignon/test-clones
+ backup=off2/julm/backup/test-clones
+ zfs destroy -R oignon/test-origin
+ zfs destroy -R oignon/test-clones
+ zfs destroy -R off2/julm/backup/test-clones
+ zfs create oignon/test-origin
+ zfs create -V 1G oignon/test-origin/d0
+ zfs snapshot oignon/test-origin/d0@snap
+ zfs create oignon/test-clones
+ zfs clone oignon/test-origin/d0@snap oignon/test-clones/d0
+ zfs clone oignon/test-origin/d0@snap oignon/test-clones/d1
+ zfs promote oignon/test-clones/d0
+ zfs destroy -r oignon/test-origin/d0
+ zfs snapshot -r oignon/test-clones@snap1
+ zfs recv -uvF off2/julm/backup/test-clones
+ zfs send -vwR oignon/test-clones@snap1
full send of oignon/test-clones@snap1 estimated size is 69.6K
full send of oignon/test-clones/d0@snap estimated size is 42.0K
send from @snap to oignon/test-clones/d0@snap1 estimated size is 624B
full send of oignon/test-clones/d1@snap1 estimated size is 42.0K
total estimated size is 154K
receiving full stream of oignon/test-clones@snap1 into off2/julm/backup/test-clones@snap1
received 22.2K stream in 1 seconds (22.2K/sec)
receiving full stream of oignon/test-clones/d0@snap into off2/julm/backup/test-clones/d0@snap
received 4.55K stream in 1 seconds (4.55K/sec)
receiving incremental stream of oignon/test-clones/d0@snap1 into off2/julm/backup/test-clones/d0@snap1
received 1.31K stream in 1 seconds (1.31K/sec)
found clone origin off2/julm/backup/test-clones/d0@snap
receiving incremental stream of oignon/test-clones/d1@snap1 into off2/julm/backup/test-clones/d1@snap1
received 1.31K stream in 1 seconds (1.31K/sec)
+ echo errno=0
errno=0
+ zfs snapshot -r oignon/test-clones@snap2
+ zfs send -vwR -i oignon/test-clones@snap1 oignon/test-clones@snap2
+ zfs recv -uvF off2/julm/backup/test-clones
send from @snap1 to oignon/test-clones@snap2 estimated size is 624B
send from @snap1 to oignon/test-clones/d0@snap2 estimated size is 624B
send from @snap1 to oignon/test-clones/d1@snap2 estimated size is 624B
total estimated size is 1.83K
receiving incremental stream of oignon/test-clones@snap2 into off2/julm/backup/test-clones@snap2
received 1.31K stream in 1 seconds (1.31K/sec)
receiving incremental stream of oignon/test-clones/d0@snap2 into off2/julm/backup/test-clones/d0@snap2
received 1.31K stream in 1 seconds (1.31K/sec)
receiving incremental stream of oignon/test-clones/d1@snap2 into off2/julm/backup/test-clones/d1@snap2
received 1.31K stream in 1 seconds (1.31K/sec)
+ echo errno=0
errno=0
+ zfs list -t all -o name,origin,clones
+ grep test-clones
off2/julm/backup/test-clones                                                   -                                     -
off2/julm/backup/test-clones@snap1                                             -                                     -
off2/julm/backup/test-clones@snap2                                             -                                     -
off2/julm/backup/test-clones/d0                                                -                                     -
off2/julm/backup/test-clones/d0@snap                                           -                                     off2/julm/backup/test-clones/d1
off2/julm/backup/test-clones/d0@snap1                                          -                                     -
off2/julm/backup/test-clones/d0@snap2                                          -                                     -
off2/julm/backup/test-clones/d1                                                off2/julm/backup/test-clones/d0@snap  -
off2/julm/backup/test-clones/d1@snap1                                          -                                     -
off2/julm/backup/test-clones/d1@snap2                                          -                                     -
oignon/test-clones                                                             -                                     -
oignon/test-clones@snap1                                                       -                                     -
oignon/test-clones@snap2                                                       -                                     -
oignon/test-clones/d0                                                          -                                     -
oignon/test-clones/d0@snap                                                     -                                     oignon/test-clones/d1
oignon/test-clones/d0@snap1                                                    -                                     -
oignon/test-clones/d0@snap2                                                    -                                     -
oignon/test-clones/d1                                                          oignon/test-clones/d0@snap            -
oignon/test-clones/d1@snap1                                                    -                                     -
oignon/test-clones/d1@snap2                                                    -                                     -
```
