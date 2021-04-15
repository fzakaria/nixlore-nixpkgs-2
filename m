From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: fix mount.fuse -o setuid=...
Date: Thu, 15 Apr 2021 19:49:38 +0000
Message-ID: <119562.rc614348766@nixpkgs.nixlore.dev>
In-Reply-To: <119562.patch.fbb8dbdac682@nixpkgs.nixlore.dev>
References: <119562@nixpkgs.nixlore.dev> <119562.patch.fbb8dbdac682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119562#discussion_r614348766
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -54,13 +54,14 @@ in stdenv.mkDerivation rec {
>      # $PATH, so it should also work on non-NixOS systems.
>      export NIX_CFLAGS_COMPILE="-DFUSERMOUNT_DIR=\"/run/wrappers/bin\""
>  
> -    sed -e 's@/bin/@${util-linux}/bin/@g' -i lib/mount_util.c
> +    substituteInPlace lib/mount_util.c --replace /bin/ ${util-linux}/bin/

+1 for that change
Edit: I see this is for `mount` and `unmout` - then the `su` replacement makes more sense but I still feel like we should briefly explain it in the commit message.
