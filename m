From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ploticus: Fix PREFAB settings, add test
Date: Sat, 18 Feb 2023 18:13:01 +0000
Message-ID: <216926.rc1111068252@nixpkgs.nixlore.dev>
In-Reply-To: <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev> <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926#discussion_r1111068252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
> @@ -7,9 +7,10 @@
>  , libjpeg
>  , gd
>  , freetype
> +, runCommand
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

You can use `finalAttrs.version` instead of relying on `rec`. That will make it update with `overrideAttrs` too.
