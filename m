From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 21:38:00 +0000
Message-ID: <209128.rc1062917463@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1062435008@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1062435008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062917463
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,34 +43,34 @@ in stdenv.mkDerivation rec {
>      then [ meson ninja pkg-config ]
>      else [ autoreconfHook gettext ];
>  
> -  outputs = [ "out" ] ++ lib.optional isFuse3 "common";
> +  outputs = [ "bin" "out" "dev" "man" ] ++ lib.optional isFuse3 "common";

There is `fuse-common` aliasing `fuse3.common`, which contains `/etc`.

The upstream changelog recommends to package like so. And `fuse3.common` should be used for `fuse2`. It's backward compatible.
https://github.com/libfuse/libfuse/blob/d372d3f80b5437e652ea501d8a4a917f7001b9d7/ChangeLog.rst#libfuse-300-2016-12-08

NixOS doesn't really use their stock `/etc/fuse.conf` or `/etc/init.d/*`, but `/etc/udev/rules.d/99-fuse3.rules` is required for both `fuse2` and `fuse3`.
