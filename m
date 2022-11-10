From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers do not support cgroup hierarchy version customization and use v1/hybrid by default
Date: Thu, 10 Nov 2022 12:21:33 +0000
Message-ID: <199006.c1310202930@nixpkgs.nixlore.dev>
In-Reply-To: <199006@nixpkgs.nixlore.dev>
References: <199006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199006#issuecomment-1310202930
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it doesn't work out of the box is that systemd checks for the existence of `/lib/systemd/libsystemd-shared-<version>.so` and a couple of other paths to see if the systemd version in the container is new enough. E.g. running
```
mkdir -p /lib/systemd
touch /lib/systemd/libsystemd-shared-250.so
```
in the container and rebooting makes it start in full unified mode (with `cgroup2` mounted on `/sys/fs/cgroup`).

I think we can set `SYSTEMD_NSPAWN_UNIFIED_HIERARCHY` unconditionally (no need to make it an option) since the unified hierarchy has been around for long enough.
