From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: Fix library path in libraries, fix ZFS mount options
Date: Thu, 26 May 2022 21:00:24 +0000
Message-ID: <172707.c1139046855@nixpkgs.nixlore.dev>
In-Reply-To: <172707@nixpkgs.nixlore.dev>
References: <172707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172707#issuecomment-1139046855
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, can you measure how the size of initrd changes with the inclusion of util-linux's mount?

`config.system.build.initialRamdisk ` sizes with `boot.initrd.compressor` `"zstd"` and `"cat"`
as well as `zfsRequiresMountHelper` forced to `true` and `false`:
```
$ du -bL initrd-*/initrd.* 
37990400        initrd-cat-zfs/initrd.cpio
37908480        initrd-cat/initrd.cpio
19839402        initrd-zstd-zfs/initrd.zst
19813067        initrd-zstd/initrd.zst
```

So shell code, util-linux mount(8) and mount.zfs(8) amount to 81920 bytes in the uncompressed ramdisk.
