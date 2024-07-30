From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 30 Jul 2024 08:31:55 +0000
Message-ID: <225051.rc1696554620@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1694559259@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1694559259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1696554620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -307,12 +326,17 @@ let
> [...]
>  
> -    passthru = { inherit go goModules vendorHash; } // passthru;
> +    passthru = {
> +      inherit go;
> +      # Canonicallize `overrideModAttrs` as an attribute overlay.
> +      # `passthru.overrideModAttrs` will be overridden
> +      # when users want to override `goModules`.
> +      overrideModAttrs = toExtension overrideModAttrs;

Quoting myself: 

> Since this is the only place that `toExtension` is used, perhaps you'd like to put it inline here? It might make the diff a bit smaller..

What do you think about this idea @ShamrockLee ?
