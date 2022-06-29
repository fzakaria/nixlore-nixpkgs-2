From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 29 Jun 2022 11:14:23 +0000
Message-ID: <175649.rc909504287@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r909504287
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -441,6 +450,15 @@ else let
> [...]
> +      envNames = lib.attrNames env;
> +      drvNames = lib.attrNames derivationArg;
> +    in
> +      assert lib.assertMsg (lib.mutuallyExclusive envNames drvNames) "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${lib.concatStringsSep ", " (lib.intersectLists envNames drvNames)}";
> +      lib.mapAttrs
> +        (n: v: assert lib.assertMsg (lib.isString v || lib.isBool v || lib.isInt v) "The ‘env’ attribute set can only contain string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)
> +        env;
> +

These checks are symptomatic of the underlying problem which is that `drvAttrs` are still also environment variables.
The "top level" arguments of `mkDerivation` shouldn't have combined its roles as both a record of known parameters and a dictionary of environment variables and a set of exported attributes, as this combinations creates uncertainty around the intent of these attributes.
