From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 23 Aug 2020 11:57:17 +0000
Message-ID: <92708.rc475210629@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r475210629
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -33,6 +64,19 @@ stdenv.mkDerivation {
>          -i Makefile.gnu Makefile.fip
>    '';
>  
> +  postPatch = ''
> +    rm -r Source/Lib/* Source/ZLib Source/OpenEXR
> +    > Source/FreeImage/PluginG3.cpp
> +    > Source/FreeImageToolkit/JPEGTransform.cpp

Appreciate the succinctness, but it would be clearer to do `echo '' > ... ` or something for these lines. I was unaware of this trick.
