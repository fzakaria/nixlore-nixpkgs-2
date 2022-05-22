From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: make static binaries not depend on Nix store paths
Date: Sun, 22 May 2022 05:20:21 +0000
Message-ID: <172892.rc878795545@nixpkgs.nixlore.dev>
In-Reply-To: <172892.rc878754018@nixpkgs.nixlore.dev>
References: <172892@nixpkgs.nixlore.dev> <172892.rc878754018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172892#discussion_r878795545
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -43,7 +43,17 @@ stdenv.mkDerivation rec {
> [...]
>        "--enable-sp-funcs"
>        "--enable-term-driver"
> -    ];
> +  ] ++ lib.optionals (stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isStatic) [
> +      # For static binaries, the point is to have a standalone binary with
> +      # minimum dependencies. So here we make sure that binaries using this
> +      # package won't depend on a terminfo database located in the Nix store.
> +      "--with-terminfo-dirs=${lib.concatStringsSep ":" [

> Having some global paths as fallback might even be a good idea on shared builds.

I guess this is for non-NixOS systems?
