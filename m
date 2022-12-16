From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: add package tests
Date: Fri, 16 Dec 2022 18:51:51 +0000
Message-ID: <206059.rc1051060457@nixpkgs.nixlore.dev>
In-Reply-To: <206059.patch.b703fb036140@nixpkgs.nixlore.dev>
References: <206059@nixpkgs.nixlore.dev> <206059.patch.b703fb036140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206059#discussion_r1051060457
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  , stdenv
> +, callPackage
>  , fetchurl
>  , fetchpatch
>  , cmake }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
And `url = "https://download.osgeo.org/geos/geos-${finalAttrs.version}.tar.bz2";` bellow.
