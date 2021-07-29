From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] cmake: Fix embedded curl on darwin
Date: Thu, 29 Jul 2021 16:01:02 +0000
Message-ID: <131969.rc679286421@nixpkgs.nixlore.dev>
In-Reply-To: <131969.patch.40f6c13c6869@nixpkgs.nixlore.dev>
References: <131969@nixpkgs.nixlore.dev> <131969.patch.40f6c13c6869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131969#discussion_r679286421
X-GitHub-Login: FRidh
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
> +    ++ lib.optionsl stdenv.isDarwin SystemConfiguration;

typo optionals
