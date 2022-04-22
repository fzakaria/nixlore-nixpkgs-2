From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Fri, 22 Apr 2022 22:09:54 +0000
Message-ID: <123743.rc856601236@nixpkgs.nixlore.dev>
In-Reply-To: <123743.rc844281098@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.rc844281098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r856601236
X-GitHub-Login: ajs124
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

Looks like this broke the `lvm2-2_02` build. Maybe we can make this conditional on the version, as well…

I understand that people want this to build with musl libc, but this really adds a bunch of maintenance overhead -.-
