From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 11:34:33 +0000
Message-ID: <119942.rc802566972@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc801052042@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc801052042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r802566972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -317,6 +317,61 @@ The script will be usually run from the root of the Nixpkgs repository but you s
> [...]
> +Note that this does not use the `rec` keyword to reuse `withFeature` in `configureFlags`.
> +The `rec` keyword works at the syntax level and is unaware of overriding.
> +
> +Instead, the definition references `finalAttrs`, allowing users to change `withFeature`
> +consistently with `overrideAttrs`.
> +
> +`finalAttrs` also contains the attribute `public`, which represents the final package,
> +including the output paths, etc.

I imagined this to be _like_ using the (currently non-existent) `mkPackage` function I wrote about here https://github.com/NixOS/rfcs/pull/92#discussion_r671741003 for working with packages that use delayed IFD and hence contain at least two derivations.

Most of the `mkPackage` wiring can be implemented by a generic "encapsulation" function that consists of an overlay structure where the direct overlay attrs are protected, by returning only the `public` attr, and `super` contains an overriding function (like `overrideAttrs`).

Perhaps I should implement that function? It makes little sense to conform to something that barely exists yet.
