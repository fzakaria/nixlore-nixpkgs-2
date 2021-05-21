From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Fri, 21 May 2021 20:39:54 +0000
Message-ID: <123743.rc637220725@nixpkgs.nixlore.dev>
In-Reply-To: <123743.rc636409199@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.rc636409199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r637220725
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -61,13 +64,27 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace '/bin/mountpoint' '${util-linux}/bin/mountpoint' \
> +      --replace '/bin/umount' '${util-linux}/bin/umount' \
> +      --replace '/bin/lsblk' '${util-linux}/bin/lsblk' \
> +      --replace '/bin/findmnt' '${util-linux}/bin/findmnt' \
> +      --replace '/bin/sort' '${coreutils}/bin/sort'
> +    ${lib.optionalString enableMdadm ''
> +      substituteInPlace scripts/blkdeactivate.sh.in \
> +        --replace '/sbin/mdadm' '${mdadm}/bin/sort' \

LGTM :)
