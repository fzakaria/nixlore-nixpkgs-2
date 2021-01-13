From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: fix reboots after 56d7e7492cbf2d61bd570f5b0a8015040e80aae9
Date: Wed, 13 Jan 2021 19:08:47 +0000
Message-ID: <108881.r567536018@nixpkgs.nixlore.dev>
In-Reply-To: <108881@nixpkgs.nixlore.dev>
References: <108881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108881#pullrequestreview-567536018
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just booted into this change. Works as expected.

```
$ systemctl cat tmp.mount
# /nix/store/4i7s80g57bqha7nna9yqcr50my0fva80-systemd-247.2/example/systemd/system/tmp.mount
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Temporary Directory (/tmp)
Documentation=https://systemd.io/TEMPORARY_DIRECTORIES
Documentation=man:file-hierarchy(7)
Documentation=https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
ConditionPathIsSymbolicLink=!/tmp
DefaultDependencies=no
Conflicts=umount.target
Before=local-fs.target umount.target
After=swap.target

[Mount]
What=tmpfs
Where=/tmp
Type=tmpfs
Options=mode=1777,strictatime,nosuid,nodev,size=50%,nr_inodes=400k

# /nix/store/2x81582q36h2g1ar9qkpc3sz4j76h3xs-system-units/tmp.mount.d/overrides.conf
[Unit]

[Mount]
Options=mode=1777
Options=strictatime
Options=rw
Options=nosuid
Options=nodev
Options=size=50%
What=tmpfs
Where=/tmp

$ mount | rg /tmp
tmpfs on /tmp type tmpfs (rw,relatime,size=16416428k)

$ df -h | rg /tmp
tmpfs                                16G   16K   16G   1% /tmp

$ df -i | rg /tmp
tmpfs                                 4104106     35    4104071    1% /tmp
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
