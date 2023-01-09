From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Mon, 09 Jan 2023 02:42:14 +0000
Message-ID: <207631.rc1064252242@nixpkgs.nixlore.dev>
In-Reply-To: <207631.rc1063084143@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev> <207631.rc1063084143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#discussion_r1064252242
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -7,21 +7,37 @@
> [...]
> +      hash = "sha256-NORv1XAmM39hXOz4AxbByzydZ5Zn3NbiWJeZHmLb0hI=";
> +      revert = true;
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/borgbackup/borg/commit/cc0ad321dc32b78ce2f2f625ae91040fddf3fd8c.patch";
> +      hash = "sha256-kM9TfjMJkmGr3XZGB85HpcwuBJV8Y/vHEGnlDMUhKso=";
> +      revert = true;
> +    })

Ah, it will prefer `st_blksize` over `DEFAULT_BUFFER_SIZE` if the filesystem where the tempfile lives answers this stat: https://github.com/python/cpython/blob/024ac542d738f56b36bdeb3517a10e93da5acab9/Lib/_pyio.py#L247-L255 or (on most platforms) similar C code: https://github.com/python/cpython/blob/85dd6cb6df996b1197266d1a50ecc9187a91e481/Modules/_io/bufferedio.c

So, dooing a little more tracing
```py
import io
import tempfile
print(io.DEFAULT_BUFFER_SIZE)

with tempfile.NamedTemporaryFile() as file:
    pass
```

`strace --trace=file --no-abbrev  python temp_test.py`

shows 
```
openat(AT_FDCWD, "/run/user/1000/tmp486dtl2p", O_RDWR|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC, 0600) = 3
newfstatat(3, "", {st_dev=makedev(0, 0x3b), st_ino=1329, st_mode=S_IFREG|0600, st_nlink=1, st_uid=1000, st_gid=100, st_blksize=4096, st_blocks=0, st_size=0, st_atime=1673231853 /* 2023-01-08T20:37:33.136371805-0600 */, st_atime_nsec=136371805, st_mtime=1673231853 /* 2023-01-08T20:37:33.136371805-0600 */, st_mtime_nsec=136371805, st_ctime=1673231853 /* 2023-01-08T20:37:33.136371805-0600 */, st_ctime_nsec=136371805}, AT_EMPTY_PATH) = 0
unlink("/run/user/1000/tmp486dtl2p")    = 0
```

On my btrfs, it got `st_blksize=4096`, so even less than the default.

I assume in whatever environment you're seeing failures, it must be considerably larger (at least > 90350 for python to not have written through anything at all), since BufferedWriter should flush through:

> https://docs.python.org/3/library/io.html#io.BufferedWriter
> The buffer will be written out to the underlying [RawIOBase](https://docs.python.org/3/library/io.html#io.RawIOBase) object under various conditions, including:
> - when the buffer gets too small for all pending data
> -  when [flush()](https://docs.python.org/3/library/io.html#io.BufferedWriter.flush) is called;
> - when a seek() is requested (for [BufferedRandom](https://docs.python.org/3/library/io.html#io.BufferedRandom) objects);
> - when the [BufferedWriter](https://docs.python.org/3/library/io.html#io.BufferedWriter) object is closed or destroyed.
