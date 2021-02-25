From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reproducible squashfs images: hard links
Date: Thu, 25 Feb 2021 08:45:03 +0000
Message-ID: <114331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114331
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `jfsutils` locally, `fsck.jfs` and `jfs_fsck` are hard-linked to each other:
```
$ nix-store --delete /nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15
$ nix-build '<nixpkgs>' -A jfsutils --option substitute false
(...)
$ ls -il /nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15/bin
total 1612
18095189 -r-xr-xr-x 2 root root 439944 Jan  1  1970 fsck.jfs
18095202 -r-xr-xr-x 1 root root 103256 Jan  1  1970 jfs_debugfs
18095189 -r-xr-xr-x 2 root root 439944 Jan  1  1970 jfs_fsck
18095197 -r-xr-xr-x 1 root root 214536 Jan  1  1970 jfs_fscklog
18095199 -r-xr-xr-x 1 root root 263376 Jan  1  1970 jfs_logdump
18095200 -r-xr-xr-x 2 root root  66648 Jan  1  1970 jfs_mkfs
18095195 -r-xr-xr-x 1 root root  36328 Jan  1  1970 jfs_tune
18095200 -r-xr-xr-x 2 root root  66648 Jan  1  1970 mkfs.jfs
```
However, when fetching the same package from the binary cache, they are separate files:
```
$ nix-store --delete /nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15
$ nix-build '<nixpkgs>' -A jfsutils
these paths will be fetched (0.18 MiB download, 1.57 MiB unpacked):
  /nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15
copying path '/nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15' from 'https://cache.nixos.org'...
/nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15
$ ls -il /nix/store/8il80j7689ssgwnw55wz5zw2hrls9lv6-jfsutils-1.1.15/bin
total 1612
17229251 -r-xr-xr-x 1 root root 439944 Jan  1  1970 fsck.jfs
17229271 -r-xr-xr-x 1 root root 103256 Jan  1  1970 jfs_debugfs
17229273 -r-xr-xr-x 1 root root 439944 Jan  1  1970 jfs_fsck
17229274 -r-xr-xr-x 1 root root 214536 Jan  1  1970 jfs_fscklog
17229275 -r-xr-xr-x 1 root root 263376 Jan  1  1970 jfs_logdump
17229276 -r-xr-xr-x 1 root root  66648 Jan  1  1970 jfs_mkfs
17229277 -r-xr-xr-x 1 root root  36328 Jan  1  1970 jfs_tune
17229278 -r-xr-xr-x 1 root root  66648 Jan  1  1970 mkfs.jfs
```
This would not be a problem, except that when creating a squashfs image containing this path, the image will also be different depending on whether these files are hard-linked or separate, making (for example) our installation ISO's not bit-by-bit reproducible: the image will be different depending on whether jfsutils was fetched from the cache or built locally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114331
