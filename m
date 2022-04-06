From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Wed, 06 Apr 2022 10:02:05 +0000
Message-ID: <123743.rc843747272@nixpkgs.nixlore.dev>
In-Reply-To: <123743.rc750257693@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.rc750257693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r843747272
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -61,13 +64,21 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace libdm/make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
> +
> +    substituteInPlace scripts/blkdeactivate.sh.in \
> +      --replace '/bin/mountpoint' '${util-linux}/bin/mountpoint' \
> +      --replace '/bin/umount' '${util-linux}/bin/umount' \
> +      --replace '/bin/lsblk' '${util-linux}/bin/lsblk' \
> +      --replace '/bin/findmnt' '${util-linux}/bin/findmnt' \
> +      --replace '/bin/sort' '${coreutils}/bin/sort' \

It gets invoked by `blk-availability.service` on shutdown, if we choose to enable that.
