From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 11 Jan 2022 19:11:30 +0000
Message-ID: <119942.rc782451220@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc781487060@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc781487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r782451220
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -305,6 +305,61 @@ The script will be usually run from the root of the Nixpkgs repository but you s
> [...]
> +Note that this does not use the `rec` keyword to reuse `withFeature` in `configureFlags`.
> +The `rec` keyword works at the syntax level and is unaware of overriding.
> +
> +Instead, the definition references `finalAttrs`, allowing users to change `withFeature`
> +consistently with `overrideAttrs`.
> +
> +`finalAttrs` also contains the attribute `public`, which represents the final package,
> +including the output paths, etc.

Sorry yes I did mean `drv.overrideAttrs (old: old)`. I wasn't reading carefully enough though to realize where the `public` attr went.

In any case, what happens if a derivation already has a `public` attr? Does `finalAttrs.public` just hide that original `public` attr? Can you say `finalAttrs.public.public` to get at it?
