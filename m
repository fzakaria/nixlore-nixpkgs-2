From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indent: fix static build
Date: Sun, 07 Nov 2021 02:54:16 +0000
Message-ID: <144957.rc744194017@nixpkgs.nixlore.dev>
In-Reply-To: <144957.patch.4802e8085d2f@nixpkgs.nixlore.dev>
References: <144957@nixpkgs.nixlore.dev> <144957.patch.4802e8085d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144957#discussion_r744194017
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/indent/default.nix b/pkgs/development/tools/misc/indent/default.nix
> @@ -10,14 +13,23 @@ stdenv.mkDerivation rec {
> [...]
> +    sed -i 's/AC_AIX/AM_PROG_AR/' configure.ac
> +  '';
>  
> -  buildInputs = [ texinfo ];
> +  preConfigure = ''
> +    sed -i 's/AR = ar/AR = @AR@/' intl/Makefile.in
> +  '';
> +  CC_FOR_BUILD = "${cross}cc";

```suggestion
  pkgsBuildBuild = [ buildPackages.stdenv.cc ];
```
