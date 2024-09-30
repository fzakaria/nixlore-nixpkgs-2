From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Mon, 30 Sep 2024 13:28:30 +0000
Message-ID: <209128.rc1781132127@nixpkgs.nixlore.dev>
In-Reply-To: <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1781132127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -23,73 +33,97 @@ in stdenv.mkDerivation rec {
> [...]
> +
> +  preConfigure =
> +    ''
> +      substituteInPlace lib/mount_util.c \
> +        --replace "/bin/mount" "${lib.getBin util-linux}/bin/mount" \
> +        --replace "/bin/umount" "${lib.getBin util-linux}/bin/umount"
> +      substituteInPlace util/mount.fuse.c \
> +        --replace "/bin/sh" "${runtimeShell}"

We should probably switch that to --replace-fail
