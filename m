From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 10 Jan 2022 19:28:09 +0000
Message-ID: <119942.rc781487060@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r781487060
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

What happens if the derivation attributes included a field called `public`?

What happens if I write something like `drv.overrideAttrs (final: final)`? Won't that turn the package into an input of itself?
