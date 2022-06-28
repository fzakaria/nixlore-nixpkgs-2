From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 28 Jun 2022 12:19:32 +0000
Message-ID: <178171.rc908410258@nixpkgs.nixlore.dev>
In-Reply-To: <178171.patch.e45d0464d501@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.patch.e45d0464d501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r908410258
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
> @@ -1,262 +1,262 @@
> [...]
> +    version = "6.3.1";
>      src = fetchurl {
> -      url = "${mirror}/official_releases/qt/6.3/6.3.0/submodules/qtpositioning-everywhere-src-6.3.0.tar.xz";
> -      sha256 = "0vi3123pa9pc4xqh6rgxwz40xvvl4w0x09fn6kdld8s5nbv51vg9";
> -      name = "qtpositioning-everywhere-src-6.3.0.tar.xz";
> +      url = "${mirror}/official_releases/qt/6.3/6.3.1/submodules/qtpositioning-everywhere-src-6.3.1.tar.xz";
> +      sha256 = "0v78wamvdw02kf9rq7m5v24q2g6jmgq4ch0fnfa014p1r978wy06";
> +      name = "qtpositioning-everywhere-src-6.3.1.tar.xz";

> error: derivation qtpositioning requires non-existent output 'out' from input derivation qtserialport

looks like some dependency is not declared
so i have to restart the build multiple times
until by accident, the dependency is in /nix/store

> $ nix-build . -A qt6.qtwebengine
> these 22 derivations will be built:
>   /nix/store/12bws6yn5n4hafkp01jrvlvm6ii35sw4-setup-hook.sh.drv
>   /nix/store/5nk779ghm8dygif8fkyi6ibg88ba2krd-qtserialport-6.3.1.drv
>   /nix/store/x4sawdx3xzwxrf52nx9lwsghfs6dhm10-qtshadertools-6.3.1.drv
>   /nix/store/cidc9vdjgyq2zi5jsjpf29fjp9cgm8ng-qtdeclarative-6.3.1.drv
>   /nix/store/6arridv0q268jrh87ddj5f1nkgn3k0fq-qtpositioning-6.3.1.drv
>   /nix/store/b1yfbdw04nfih0z668jm696glaim78kj-qtwebsockets-6.3.1.drv
>   /nix/store/rx5h1zrdqlhk73j66q3d1y81rds1jn7c-qtwebchannel-6.3.1.drv
>   /nix/store/z7miq2jhp37dcx81mskxh1y88ac016jh-ninja-tokenpool-unstable-2022-02-13.drv
>   /nix/store/w3lfyqq9dp5qxrflsqnvykl1d0f30lx3-qtwebengine-6.3.1.drv
> ...
> error: derivation '/nix/store/6arridv0q268jrh87ddj5f1nkgn3k0fq-qtpositioning-6.3.1.drv' requires non-existent output 'out' from input derivation '/nix/store/5nk779ghm8dygif8fkyi6ibg88ba2krd-qtserialport-6.3.1.drv'

> $ nix-build . -A qt6.qtserialport
> /nix/store/gmbllljkz48lyajgkw2fj6y559svfpw6-qtserialport-6.3.1

> $ nix-build . -A qt6.qtpositioning
> /nix/store/hawd4q0qyp5ggjkq3bij92a2kkfc2n9c-qtpositioning-6.3.1

> $ nix-build . -A qt6.qtwebengine
> these 4 derivations will be built:
>   /nix/store/6arridv0q268jrh87ddj5f1nkgn3k0fq-qtpositioning-6.3.1.drv
>   /nix/store/b1yfbdw04nfih0z668jm696glaim78kj-qtwebsockets-6.3.1.drv
>   /nix/store/rx5h1zrdqlhk73j66q3d1y81rds1jn7c-qtwebchannel-6.3.1.drv
>   /nix/store/w3lfyqq9dp5qxrflsqnvykl1d0f30lx3-qtwebengine-6.3.1.drv
> ...
> error: derivation '/nix/store/w3lfyqq9dp5qxrflsqnvykl1d0f30lx3-qtwebengine-6.3.1.drv' requires non-existent output 'out' from input derivation '/nix/store/6arridv0q268jrh87ddj5f1nkgn3k0fq-qtpositioning-6.3.1.drv'

> $ nix-build . -A qt6.qtwebengine
> this derivation will be built:
>   /nix/store/w3lfyqq9dp5qxrflsqnvykl1d0f30lx3-qtwebengine-6.3.1.drv
> ...
