From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] cmake: Fix embedded curl on darwin
Date: Fri, 30 Jul 2021 07:53:34 +0000
Message-ID: <131969.rc679726590@nixpkgs.nixlore.dev>
In-Reply-To: <131969.rc679724170@nixpkgs.nixlore.dev>
References: <131969@nixpkgs.nixlore.dev> <131969.rc679724170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131969#discussion_r679726590
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -51,7 +52,8 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals useSharedLibraries [ bzip2 curlMinimal expat libarchive xz zlib libuv rhash ]
>      ++ lib.optional useOpenSSL openssl
>      ++ lib.optional useNcurses ncurses
> -    ++ lib.optional withQt5 qtbase;
> +    ++ lib.optional withQt5 qtbase
> +    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.SystemConfiguration;

That was my first attempt, but
```
 $ nix-build -A pkgs.cmake                                unzip
error: anonymous function at /home/tobim/projects/nixpkgs/pkgs/development/tools/build-managers/cmake/default.nix:1:1 called without required argument 'SystemConfiguration'

       at /home/tobim/projects/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
(use '--show-trace' to show detailed location information)
```
I suspect `libsForQt5.callPackage` as the culprit, but didn't really investigate.
