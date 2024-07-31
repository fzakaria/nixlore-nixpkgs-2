From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Wed, 31 Jul 2024 16:02:30 +0000
Message-ID: <225051.rc1698761954@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1697886511@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1697886511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1698761954
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,62 @@ The following is an example expression using `buildGoModule`:
> [...]
> +Overriding `<pkg>.goModules` by calling `goModules.overrideAttrs` is unsupported. Still, it is possible to override the `vendorHash` (`goModules`'s `outputHash`) and the `pre`/`post` hooks for both the build and patch phases of the primary and `goModules` derivation. Alternatively, the primary derivation provides an overridable `passthru.overrideModAttrs` function to store the attribute overlay implicitly taken by `goModules.overrideAttrs`. Here's an example usage of `overrideModAttrs`:
> +
> +```nix
> +let
> +  pet-foo = pkgs.overrideAttrs (
> +    finalAttrs: previousAttrs: {
> +      passthru = previousAttrs.passthru // {
> +        overrideModAttrs = lib.composeExtensions previousAttrs.passthru.overrideModAttrs (

Should we also ask readers to stick to the overlay pattern (`finalModAttrs: previousModAttrs: { ... }`, without omitting the two arguments) to ensure composability?
