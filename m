From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: add package tests
Date: Fri, 16 Dec 2022 21:26:50 +0000
Message-ID: <206059.rc1051176683@nixpkgs.nixlore.dev>
In-Reply-To: <206059.rc1051060457@nixpkgs.nixlore.dev>
References: <206059@nixpkgs.nixlore.dev> <206059.rc1051060457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206059#discussion_r1051176683
X-GitHub-Login: imincik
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

@sikmir , thank you for review. In PR #205770 I've got advice that it is actually recommended to keep `rec` even when using `stdenv.mkDerivation + finalAttrs`. Do you have some strong opinion on this ?
