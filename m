From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Wed, 01 Mar 2023 04:59:54 +0000
Message-ID: <217243.rc1121148347@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1121148347
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -542,11 +545,17 @@ else let
> [...]
> +
>  in
>  
>  lib.extendDerivation
>    validity.handled
> -  ({
> +  (
> +    lib.optionalAttrs (! attrs.__cleanAttrs or false) {

Why not add __cleanAttrs to the function `attrs` and give it a default?
Currently one now has to read the implementation of mkDerivation in order to discover that there is a `__cleanAttrs` argument which is not optimal.
