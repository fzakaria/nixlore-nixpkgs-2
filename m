From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sun, 20 Aug 2023 10:19:08 +0000
Message-ID: <227900.rc1299350871@nixpkgs.nixlore.dev>
In-Reply-To: <227900.patch.ba1dcb2e265c@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.patch.ba1dcb2e265c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1299350871
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -161,6 +171,13 @@ stdenv.mkDerivation (finalAttrs: {
>      export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
>  
>      ./bin/syncqt.pl -version $version
> +  '' + lib.optionalString (stdenv.buildPlatform.canExecute != stdenv.hostPlatform) ''

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
```
