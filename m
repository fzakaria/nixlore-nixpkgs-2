From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.mongodb: 1.15.0 -> 1.16.1
Date: Mon, 10 Jul 2023 11:07:19 +0000
Message-ID: <242366.rc1258087278@nixpkgs.nixlore.dev>
In-Reply-To: <242366.patch.5416f26eee04@nixpkgs.nixlore.dev>
References: <242366@nixpkgs.nixlore.dev> <242366.patch.5416f26eee04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242366#discussion_r1258087278
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
> @@ -25,12 +35,16 @@ buildPecl {
>      snappy
>      zlib
>      pcre2
> -  ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    Security
> +    CommonCrypto

```suggestion
    Libsystem
```
