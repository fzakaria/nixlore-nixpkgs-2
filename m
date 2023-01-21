From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Sat, 21 Jan 2023 11:47:40 +0000
Message-ID: <211126.rc1083280557@nixpkgs.nixlore.dev>
In-Reply-To: <211126.patch.e1ef521cffc2@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev> <211126.patch.e1ef521cffc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#discussion_r1083280557
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -106,7 +104,15 @@ stdenv.mkDerivation {
> [...]
>    ;
>  
> -  outputs = [ "out" "info" "man" ];
> +  outputs = [ "out" "info" "man" "dev" ]
> +  # Ideally we would like to always install 'lib' into a separate
> +  # target. Unfortunately cross-compiled binutils installs libraries
> +  # across both `$lib/lib/` and `$out/$target/lib` with a reference
> +  # from $out to $lib. Probably a binutils bug: all libraries should go

I agree.

I fought with this for a few hours trying to fix up all the contorted paths that binutils' `make install` creates and finally gave up.
