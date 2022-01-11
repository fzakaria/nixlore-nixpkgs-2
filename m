From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 11 Jan 2022 19:59:06 +0000
Message-ID: <119942.rc782483447@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc781487060@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc781487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r782483447
X-GitHub-Login: roberth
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


> In any case, what happens if a derivation already has a `public` attr? Does `finalAttrs.public` just hide that original `public` attr?

Yes

> Can you say `finalAttrs.public.public` to get at it?

Yes, `mkDerivation` returns most if not all of its arguments, so you can.

```
nix-repl> (stdenv.mkDerivation (finalAttrs: { public = true; })).public                          
true

nix-repl> (stdenv.mkDerivation (finalAttrs: { public = true; viaFinal = finalAttrs.public.public; })).viaFinal
true

nix-repl> p = stdenv.mkDerivation (finalAttrs: { public = true; })

nix-repl> (p.overrideAttrs (previousAttrs: { via = previousAttrs.public; })).via
true

nix-repl> (p.overrideAttrs (finalAttrs: previousAttrs: { via = finalAttrs.public.public; })).via
true
```
