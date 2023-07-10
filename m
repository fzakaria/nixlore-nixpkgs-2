From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions: prevent `buildPecl` to always use the same version of PHP
Date: Mon, 10 Jul 2023 14:48:43 +0000
Message-ID: <242655.rc1258382876@nixpkgs.nixlore.dev>
In-Reply-To: <242655.rc1258381076@nixpkgs.nixlore.dev>
References: <242655@nixpkgs.nixlore.dev> <242655.rc1258381076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242655#discussion_r1258382876
X-GitHub-Login: drupol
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

Fixed.
