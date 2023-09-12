From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 02:52:29 +0000
Message-ID: <252348.c1714886565@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1714886565
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's related to the above crash, but we have a bunch of missing modules from initrd like crc32c:
> 
> ```shell
> $ ❯ grep -E 'select|depends' Kconfig
>         depends on BLOCK
>         select EXPORTFS
>         select CLOSURES
>         select LIBCRC32C
>         select CRC64
>         select FS_POSIX_ACL
>         select LZ4_COMPRESS
>         select LZ4_DECOMPRESS
>         select LZ4HC_COMPRESS
>         select LZ4HC_DECOMPRESS
>         select ZLIB_DEFLATE
>         select ZLIB_INFLATE
>         select ZSTD_COMPRESS
>         select ZSTD_DECOMPRESS
>         select CRYPTO_SHA256
>         select CRYPTO_CHACHA20
>         select CRYPTO_POLY1305
>         select KEYS
>         select RAID6_PQ
>         select XOR_BLOCKS
>         select XXHASH
>         select SRCU
>         select SYMBOLIC_ERRNAME
>         select MEAN_AND_VARIANCE
> ```
> 
> We could also expand the test suite to include some variations, the new mount wrapper supports UUIDs, and they currently break some stuff in systemd:
> 
> ```
> Sep 09 12:05:44 Purple-Sunrise systemd[1]: Failed to start Remount Root and Kernel File Systems.
> Sep 09 12:05:44 Purple-Sunrise systemd[1]: systemd-remount-fs.service: Failed with result 'exit-code'.
> Sep 09 12:05:44 Purple-Sunrise systemd[1]: systemd-remount-fs.service: Main process exited, code=exited, status=1/FAILURE
> Sep 09 12:05:44 Purple-Sunrise systemd-remount-fs[653]: /nix/store/vmm9fdvcw59s6yr8imjpkhs1b0spjnfc-util-linux-minimal-2.38.1-bin/bin/mount for / exited with exit status >
> Sep 09 12:05:44 Purple-Sunrise systemd-remount-fs[655]: mount: /: can't find UUID=927137d3-8864-4756-9c7e-3b9d1efff07b.
> ```

That is directly related I believe, since bcachefs used crc32 by default. I'll investigate it.
