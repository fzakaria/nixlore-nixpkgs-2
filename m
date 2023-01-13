From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Fri, 13 Jan 2023 02:13:08 +0000
Message-ID: <209128.rc1068849713@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1068297139@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1068297139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1068849713
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,50 +44,73 @@ in stdenv.mkDerivation rec {
> [...]
> +  # $PATH, so it should also work on non-NixOS systems.
> +  NIX_CFLAGS_COMPILE = ''-DFUSERMOUNT_DIR="/run/wrappers/bin"'';
> +
>    preConfigure = ''
> -    export MOUNT_FUSE_PATH=$out/sbin
> +    substituteInPlace lib/mount_util.c \
> +      --replace "/bin/mount" "${lib.getBin util-linux}/bin/mount" \
> +      --replace "/bin/umount" "${lib.getBin util-linux}/bin/umount"

Yes. `fusermount{3,}` itself is an SUID binary, `mount.fuse{3,}` requires root.
