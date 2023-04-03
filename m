From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Mon, 03 Apr 2023 18:00:12 +0000
Message-ID: <217243.rc1156281864@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1156281864
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -542,11 +548,37 @@ else let
> [...]
> +
>  in
>  
>  lib.extendDerivation
>    validity.handled
> -  ({
> +  (
> +    lib.optionalAttrs (__cleanAttrs != true) (maybeWarnCleanAttrs {

This removes `inputDerivation` when `__cleanAttrs == true`, I'm not sure if that makes sense, since `.inputDerivation` is meant to be a public stable interface. While it might not be needed anymore since [`mkShell` is now buildable](https://github.com/NixOS/nixpkgs/pull/153194), I'm not sure if this should be decided here.
