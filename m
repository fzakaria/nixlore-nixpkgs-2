From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Wed, 06 Apr 2022 15:45:40 +0000
Message-ID: <123743.rc844106750@nixpkgs.nixlore.dev>
In-Reply-To: <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r844106750
X-GitHub-Login: 7c6f434c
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

Is it a bad idea to just replace with unqualified search-in-$PATH bare name?
