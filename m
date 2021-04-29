From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 29 Apr 2021 10:23:21 +0000
Message-ID: <119942.rc622920014@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc620469182@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc620469182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r622920014
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -18,7 +18,16 @@ in rec {
> [...]
> +      fn =
> +        if builtins.isFunction fnOrAttrs
> +        then fnOrAttrs
> +        else _: fnOrAttrs;
> +      this = mkDerivation_ (transform: mkDerivation (transform fn)) (fn { inherit this; });
> +    in this;
> +
> +  mkDerivation_ = remakeDerivation:

I've made it look like `makeExtensible` instead and documented the differences. That also means I'm adding `overrideAttrs` in `makeDerivationExtensible`, just after applying the user's function.
So this is closer to the `lib` functions and moves all of the overriding stuff outside `mkDerivation_`.
