From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Sat, 09 Jan 2021 18:16:22 +0000
Message-ID: <108860.c757346068@nixpkgs.nixlore.dev>
In-Reply-To: <108860@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#issuecomment-757346068
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be re-adding `systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";`

With that, you get something like
```
# /nix/store/q6ylicsava582g55mdx0788yg2fib7js-systemd-246.6/example/systemd/system/tmp.mount
#  SPDX-License-Identifier: LGPL-2.1+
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

# /nix/store/xgxf0nqiimbzmvzrqz77xrdbijdkkiy0-system-units/tmp.mount.d/overrides.conf
[Unit]

[Mount]
Options=mode=1777,strictatime,rw,nosuid,nodev,size=50%,huge=within_size
What=tmpfs
Where=/tmp
```
