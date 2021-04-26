From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 16:48:41 +0000
Message-ID: <119942.rc620473502@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r620473502
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -354,7 +363,14 @@ in rec {
> [...]
> -           overrideAttrs = f: mkDerivation (attrs // (f attrs));
> +           overrideAttrs = f:
> +              remakeDerivation (
> +                  # remakeDerivation will pass us the original function
> +                  oldf:
> +                    # this function body is exactly like a mkDerivation argument
> +                    { this, ... }@t:
> +                    let attrs = oldf t; in attrs // f (attrs // { inherit this; })

f's parameter is like `super`, but what if we did another round of `builtins.isFunction` trickery so we could have `super` and `self` parameters? Then this would better match other such things in Nixpkgs, and also, we can get rid off `rec { ... }` `mkDerivation` arguments which are hard to override.

I think we can also use `lib.fixed-points.extend` at that point.
