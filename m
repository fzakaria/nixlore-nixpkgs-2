From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 16:43:15 +0000
Message-ID: <119942.rc620469182@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r620469182
X-GitHub-Login: Ericson2314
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

I would make this take `overrideAttrs` not `remakeDerivation`, so we can do all the "extensions and fixed points" combinatorics above.
