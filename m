From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Our swap creation uses fallocate, against the suggestion of man swapon
Date: Thu, 04 Nov 2021 03:14:51 +0000
Message-ID: <144572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144572
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/42e9ec0c3962c4070a13ff7c403d5cde0b6237ae/nixos/modules/config/swap.nix#L217

https://man7.org/linux/man-pages/man8/swapon.8.html

> Files with holes
>     The swap file implementation in the kernel expects to be able to write to the file directly, without the assistance of the filesystem.  This is a problem on files with holes or on copy-on-write files on filesystems like Btrfs.
>
>    Commands like cp(1) or truncate(1) create files with holes.  These files will be rejected by swapon.
>
>    Preallocated files created by fallocate(1) may be interpreted as files with holes too depending of the filesystem.  Preallocated swap files are supported on XFS since Linux 4.18.
>
>    The most portable solution to create a swap file is to use dd(1) and /dev/zero.

We could also only `fallocate` on filesystems where it's sure to work.

(Just on this topic, we should probably `chattr +C` too if possible)

CC @abbradar as the person behind the most changed lines in `swap.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144572
