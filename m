From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clpm: fix darwin build
Date: Fri, 14 May 2021 21:33:16 +0000
Message-ID: <123029.rc632818708@nixpkgs.nixlore.dev>
In-Reply-To: <123029.rc632778474@nixpkgs.nixlore.dev>
References: <123029@nixpkgs.nixlore.dev> <123029.rc632778474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123029#discussion_r632818708
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      runHook preBuild
>  
> -    ln -s ${openssl.out}/lib/libcrypto.so.* .
> -    ln -s ${openssl.out}/lib/libssl.so.* .
> +    ln -s ${openssl.out}/lib/libcrypto.* .

The convention is build/host/target. The target only applies to building cross compilers.

I think, `*.${ext}*` is still better than just `*`. It, at the very least, signals the intention to only link dynamic libraries.
