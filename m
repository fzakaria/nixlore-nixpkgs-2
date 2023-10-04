From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 04 Oct 2023 23:21:53 +0000
Message-ID: <258812.rc1346582198@nixpkgs.nixlore.dev>
In-Reply-To: <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1346582198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -311,7 +311,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ] ++ lib.optionals (mysqlSupport) [
>        "-L" "${libmysqlclient}/lib"
>        "-I" "${libmysqlclient}/include"
> -    ] ++ lib.optional (qttranslations != null) [
> +    ] ++ lib.optional (withQttranslation && (qttranslations != null)) [

On what is this based? It does not seem to depend on gtk3 directly.
