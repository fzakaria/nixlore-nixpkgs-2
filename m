From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdiplus: 6.0.5 -> 6.1
Date: Sat, 10 Jun 2023 12:10:16 +0000
Message-ID: <236930.rc1225322639@nixpkgs.nixlore.dev>
In-Reply-To: <236930.patch.9adb210298b0@nixpkgs.nixlore.dev>
References: <236930@nixpkgs.nixlore.dev> <236930.patch.9adb210298b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236930#discussion_r1225322639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgdiplus/default.nix b/pkgs/development/libraries/libgdiplus/default.nix
> @@ -1,18 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, glib, cairo, Carbon, fontconfig
> +{ lib, stdenv, fetchzip, pkg-config, glib, cairo, Carbon, fontconfig
>  , libtiff, giflib, libjpeg, libpng
>  , libXrender, libexif, autoreconfHook, fetchpatch }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (self: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
that's the standard name we use
