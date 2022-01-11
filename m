From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 11 Jan 2022 08:19:59 +0000
Message-ID: <119942.rc781865065@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc781487060@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc781487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r781865065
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

The `mkDerivation` caller or overrider can still set `public`, but the overrider can only read that value back from `previousAttrs`; not `finalAttrs`. `previousAttrs` is also the legacy one, so this won't break derivations that already have a `public` attr, which would be out-of-tree ones.

> `drv.overrideAttrs (final: final)`

This parameter shouldn't be called `final`, as a one-argument `overrideAttrs` behaves as it always did: `previousAttrs` (or `old`). It is equal to `drv`.

> something like `drv.overrideAttrs (final: final)`

Just like with overlays, `drv.overrideAttrs (finalAttrs: previousAttrs: finalAttrs)` produces a detectable infinite recursion.

I've managed to insert a custom error message, even if it's a bit hacky. Here's a somewhat realistic attempt of trying to define an attr only when another attr is defined. This is fundamentally impossible in Nix (as it currently exists; I believe @Infinisil tried to change this once. I don't know if that project has succeeded.), because the attributes part of the attrset is a strict data structure. 

```
nix-repl> (stdenv.mkDerivation { name = "hi"; public = "hi"; }).overrideAttrs (finalAttrs: previousAttrs: lib.optionalAttrs (finalAttrs?foo) { bar = "Only if we'll have foo for sure!"; }) 
error: infinite recursion encountered

       at /home/user/h/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:27:22:

           26|       # An infinite recursion here can be caused by having the attribute names of expression `e` in .overrideAttrs(finalAttrs: previousAttrs: e) depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           27|       args = rattrs (args // { inherit public; });
             |                      ^
           28|       #              ^^^^
```
