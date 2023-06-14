From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: split mount, login and swap utils into their own outputs
Date: Wed, 14 Jun 2023 08:44:49 +0000
Message-ID: <236463.rc1229242521@nixpkgs.nixlore.dev>
In-Reply-To: <236463.rc1226973749@nixpkgs.nixlore.dev>
References: <236463@nixpkgs.nixlore.dev> <236463.rc1226973749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236463#discussion_r1229242521
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -106,6 +111,18 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> +    moveToOutput bin/mount "$mount"
> +    moveToOutput bin/umount "$mount"
> +    ln -svf "$mount/bin/"* $bin/bin/

I think so; the one weird case here would be if nothing exists in $mount/bin (so it expands to nothing rather than the literal glob due to stdenv's `nullglob`) and we end up with no argument, and ln creates a symlink to $bin/bin in the working directory.
