From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Thu, 07 Apr 2022 10:28:08 +0000
Message-ID: <123743.rc844975439@nixpkgs.nixlore.dev>
In-Reply-To: <123743.rc844106750@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.rc844106750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r844975439
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -82,6 +85,19 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    substituteInPlace scripts/blkdeactivate.sh.in \
> +      --replace '/bin/mountpoint' '${util-linux}/bin/mountpoint' \
> +      --replace '/bin/umount' '${util-linux}/bin/umount' \
> +      --replace '/bin/lsblk' '${util-linux}/bin/lsblk' \
> +      --replace '/bin/findmnt' '${util-linux}/bin/findmnt' \
> +      --replace '/bin/sort' '${coreutils}/bin/sort' \
> +      --replace '/sbin/mdadm' '${if enableMdadm then mdadm else "/run/current-system/sw"}/bin/mdadm' \

It's not a bad idea per-se, but it won't work here, I think.

That is, because the script does stuff like:
```
        if test -f "$LVM"; then
                LVM_AVAILABLE=1
        else
                LVM_AVAILABLE=0
        fi
```
which, now that I look at it, will still break, because `-f` tests for a "regular file" and we have symlinks in `/run/current-system/sw/bin`. More patching needed.

Edit: nevermind, symlinks are apparently regular files? Or it just resolves the symlink?
