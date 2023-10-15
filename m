From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Sun, 15 Oct 2023 20:58:17 +0000
Message-ID: <258812.rc1359948974@nixpkgs.nixlore.dev>
In-Reply-To: <258812.rc1346582198@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.rc1346582198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1359948974
X-GitHub-Login: Izorkin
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

Error with this variant:
```
       error: cannot coerce null to a string

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/development/libraries/qt-5/modules/qtbase.nix:316:26:

          315|       # depends on x11
          316|       "-translationdir" "${qttranslations}/translations"
             |                          ^
          317|     ]
```
