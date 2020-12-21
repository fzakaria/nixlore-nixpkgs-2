From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Dec 2020 04:31:07 +0000
Message-ID: <89793.rc546503713@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.98f84ec1d36e@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.98f84ec1d36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546503713
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -42,7 +42,8 @@ stdenv.mkDerivation rec {
>  
>    setupHook = ./setup-hook.sh;
>  
> -  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing"
> +    + "-Wno-error=narrowing";

https://sourceforge.net/p/p7zip/bugs/226/

(Also, this will break on clang, the flags need to be space-separated)
