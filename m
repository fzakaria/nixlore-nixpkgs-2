From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] cmake: Fix embedded curl on darwin
Date: Mon, 02 Aug 2021 14:27:07 +0000
Message-ID: <131969.rc681018098@nixpkgs.nixlore.dev>
In-Reply-To: <131969.rc679724170@nixpkgs.nixlore.dev>
References: <131969@nixpkgs.nixlore.dev> <131969.rc679724170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131969#discussion_r681018098
X-GitHub-Login: SuperSandro2000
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

This need a comment explaining the situation or it will be removed with the next occasion.
