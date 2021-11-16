From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Tue, 16 Nov 2021 13:11:32 +0000
Message-ID: <123743.rc750257693@nixpkgs.nixlore.dev>
In-Reply-To: <123743@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r750257693
X-GitHub-Login: flokli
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

`blkdeactivate` gets invoked by users, not scripts, right? Can't we be semi-sure that `util-linux` and `coreutils` are in user `$PATH` (due to `nixos/modules/config/system-path.nix`)?
