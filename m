From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] cmake: Fix embedded curl on darwin
Date: Mon, 02 Aug 2021 19:43:14 +0000
Message-ID: <131969.rc681225479@nixpkgs.nixlore.dev>
In-Reply-To: <131969.rc679724170@nixpkgs.nixlore.dev>
References: <131969@nixpkgs.nixlore.dev> <131969.rc679724170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131969#discussion_r681225479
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

> That argument will probably be missing in the `stdenv` bootstrap phases. That might warrant

I figured as much, but didn't get around to fix it until now.

> This need a comment explaining the situation or it will be removed with the next occasion.

I opted to pass `null` explicitly in all-packages.nix and added a comment there.
