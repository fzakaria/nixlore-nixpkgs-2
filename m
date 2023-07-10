From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions: prevent `buildPecl` to always use the same version of PHP
Date: Mon, 10 Jul 2023 14:47:26 +0000
Message-ID: <242655.rc1258381076@nixpkgs.nixlore.dev>
In-Reply-To: <242655.patch.bcb9b2b7230e@nixpkgs.nixlore.dev>
References: <242655@nixpkgs.nixlore.dev> <242655.patch.bcb9b2b7230e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242655#discussion_r1258381076
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
> @@ -35,8 +34,8 @@ php.buildPecl rec {
>      zlib
>      pcre2
>    ] ++ lib.optionals stdenv.isDarwin [
> -    Security
> -    Libsystem
> +    darwin.apple_sdk_11_0.frameworks.Security
> +    darwin.Libsystem

```suggestion
    darwin.apple_sdk_11_0.Libsystem
```
