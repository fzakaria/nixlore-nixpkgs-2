From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 14:46:01 +0000
Message-ID: <209128.rc1062553924@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1062410715@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1062410715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062553924
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,34 +43,34 @@ in stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "bin" "out" "dev" "man" ] ++ lib.optional isFuse3 "common";
>  
>    mesonFlags = lib.optionals isFuse3 [
>      "-Dudevrulesdir=/udev/rules.d"
>      "-Duseroot=false"
> +    # `fuserconf_path` is pinned to `/etc/fuse.conf` in `./fuse3-install.patch`,
> +    # we are free to modify this option now.
> +    "-Dsysconfdir=${placeholder "common"}/etc"

It is already guarded with `lib.optionals isFuse3` some line above 🤦‍♂️
