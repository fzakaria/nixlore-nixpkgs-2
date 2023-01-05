From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 14:55:25 +0000
Message-ID: <209128.rc1062564748@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1062435593@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1062435593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062564748
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,34 +43,34 @@ in stdenv.mkDerivation rec {
> [...]
> +  '' + lib.optionalString (!isFuse3) ''
> +    export MOUNT_FUSE_PATH=$bin/bin
> +
> +    # Ignored for fuse2, see preFixup.
> +    export INIT_D_PATH=$TMPDIR/etc/init.d
> +    export UDEV_RULES_PATH=$TMPDIR/etc/udev/rules.d
> +
> +    substituteInPlace util/mount.fuse.c --replace '"su"' '"${shadow.su}/bin/su"'

This line already exists before this PR.
`su` is used [here](https://github.com/libfuse/libfuse/blob/fuse-2.9.9/util/mount.fuse.c#L216) in `mount.fuse` for some reason. I'd expect user to call this binary with `sudo`, yes? Maybe we should just patch this code out.
