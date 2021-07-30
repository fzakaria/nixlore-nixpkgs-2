From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] cmake: Fix embedded curl on darwin
Date: Fri, 30 Jul 2021 07:49:26 +0000
Message-ID: <131969.rc679724170@nixpkgs.nixlore.dev>
In-Reply-To: <131969.patch.40f6c13c6869@nixpkgs.nixlore.dev>
References: <131969@nixpkgs.nixlore.dev> <131969.patch.40f6c13c6869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131969#discussion_r679724170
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

```suggestion
    ++ lib.optional stdenv.isDarwin SystemConfiguration;
```
We don't use darwin as an input for frameworks.
