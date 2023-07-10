From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions: prevent `buildPecl` to always use the same version of PHP
Date: Mon, 10 Jul 2023 15:05:49 +0000
Message-ID: <242655.rc1258409213@nixpkgs.nixlore.dev>
In-Reply-To: <242655.rc1258380449@nixpkgs.nixlore.dev>
References: <242655@nixpkgs.nixlore.dev> <242655.rc1258380449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242655#discussion_r1258409213
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -247,9 +247,9 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>      memcached = callPackage ../development/php-packages/memcached { };
>  
> -    mongodb = pkgs.darwin.apple_sdk_11_0.callPackage ../development/php-packages/mongodb {
> -      inherit (pkgs.darwin.apple_sdk_11_0.frameworks) Security;
> -      inherit (pkgs.darwin.apple_sdk_11_0) Libsystem;
> +    mongodb = callPackage ../development/php-packages/mongodb {
> +      inherit (pkgs.darwin.apple_sdk_11_0) stdenv;

I think `stdenv = if stdenv.isDarwin then pkgs.darwin.apple_sdk_11_0.stdenv else stdenv` is the most common pattern. A `// lib.optionalAttrs stdenv.isDarwin { inherit (pkgs.darwin.apple_sdk_11_0) stdenv; }` should also do the trick, though.
