From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sun, 14 Aug 2022 06:17:15 +0000
Message-ID: <175649.rc945235228@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc909504287@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc909504287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r945235228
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

Resolving because of scope creep, see https://github.com/NixOS/nixpkgs/pull/175649#discussion_r945235090
