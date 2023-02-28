From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run toString on lists in env to allow lists in env
Date: Tue, 28 Feb 2023 12:59:23 +0000
Message-ID: <217962.rc1120024908@nixpkgs.nixlore.dev>
In-Reply-To: <217962.patch.c18190fd697d@nixpkgs.nixlore.dev>
References: <217962@nixpkgs.nixlore.dev> <217962.patch.c18190fd697d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217962#discussion_r1120024908
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -537,8 +537,8 @@ else let
>      assert lib.assertMsg (overlappingNames == [ ])
>        "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${lib.concatStringsSep ", " overlappingNames}";
>      lib.mapAttrs
> -      (n: v: assert lib.assertMsg (lib.isString v || lib.isBool v || lib.isInt v || lib.isDerivation v)
> -        "The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)
> +      (n: v: assert lib.assertMsg (lib.isString v || lib.isBool v || lib.isInt v || lib.isDerivation v || lib.isList v)
> +        "The ‘env’ attribute set can only contain derivation, list, string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; (if lib.isList v then toString v else v))

I don't think `toString` is the right behavior.
IIUC, `env` is treated as a normal string coercion, and not a `toString` invocation. This affects the list item interpretation of paths:

```
nix-repl> "${./lib}"
"/nix/store/68rmyx4vrvghbkkqlhvb9kv63n761nvc-lib"

nix-repl> "${toString [./lib]}"
"/home/user/nixpkgs/lib"
```

I expect the same inconsistency to occur in `env` (although tbh I didn't check). This is bad. Paths should always behave the same. Their default interpretation is as a vehicle for inserting sources into derivations, and I think we should stick to that. The eval-time location of the sources has nothing to do with the build.

Furthermore, in many, but not all cases, a separator would be expected to be inserted, usually `:`. I don't think we should make any assumptions about this either. Explicit `concatStringsSep` is good for reading and understanding, whereas implicit behavior is where we expose ourselves to silly bugs and overcomplicated compatibility behaviors. There's even a performance cost. `mkDerivation` is basically our most low level function when it comes to packaging, so we better be careful.
