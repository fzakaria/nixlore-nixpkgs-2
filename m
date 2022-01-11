From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Tue, 11 Jan 2022 08:31:17 +0000
Message-ID: <119942.rc781878278@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc781487060@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc781487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r781878278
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

Infinite recursion involving `builtins.derivation`. I feel like this is more unlikely and it prints a somewhat informative error message:

```
$ nix-instantiate --expr 'with import ./. {}; (stdenv.mkDerivation { name = "hi"; public = "hi"; }).overrideAttrs (finalAttrs: previousAttrs: { bar = finalAttrs.public; })' --show-trace
error: infinite recursion encountered

       at //builtin/derivation.nix:19:19:
       … while evaluating the attribute 'bar' of the derivation 'hi'

       at /home/user/h/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

```
