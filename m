From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Wed, 06 Apr 2022 18:46:42 +0000
Message-ID: <123743.rc844281098@nixpkgs.nixlore.dev>
In-Reply-To: <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r844281098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -82,6 +85,19 @@ stdenv.mkDerivation rec {
> [...]
>    '' + lib.optionalString (lib.versionAtLeast version "2.03") ''
>      substituteInPlace libdm/make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
> +
> +    substituteInPlace scripts/blk_availability_systemd_red_hat.service.in \
> +      --replace '/usr/bin/true' '${coreutils}/bin/true'
> +
> +    substituteInPlace scripts/blkdeactivate.sh.in \
> +      --replace '/bin/mountpoint' '${util-linux}/bin/mountpoint' \

Can you apply a fetch with `substituteAll` instead of just running `substituteInPlace`, similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/davfs2/default.nix#L24-L31?

That way, we don't just silently regress on package bumps, but the patches fail to apply.
