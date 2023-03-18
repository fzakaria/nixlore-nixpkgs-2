From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt-5/modules/qtbase.nix: set flags for cross compilation
Date: Sat, 18 Mar 2023 15:47:16 +0000
Message-ID: <220314.rc1141039172@nixpkgs.nixlore.dev>
In-Reply-To: <220314.patch.bf254efceded@nixpkgs.nixlore.dev>
References: <220314@nixpkgs.nixlore.dev> <220314.patch.bf254efceded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220314#discussion_r1141039172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -152,6 +155,14 @@ stdenv.mkDerivation (finalAttrs: {
>      export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
>  
>      ./bin/syncqt.pl -version $version
> +  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # QT's configure script will refuse to use pkg-config unless
> +    # these two environment variables are set

```suggestion
    # QT's configure script will refuse to use pkg-config unless these two environment variables are set
```
