From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Mon, 15 Aug 2022 18:17:14 +0000
Message-ID: <175649.rc946006824@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc945691045@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc945691045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r946006824
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -441,6 +450,15 @@ else let
>                     else true);
>      };
>  
> +    checkedEnv = let
> +      envNames = lib.attrNames env;
> +      drvNames = lib.attrNames derivationArg;
> +    in
> +      assert lib.assertMsg (lib.mutuallyExclusive envNames drvNames) "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${lib.concatStringsSep ", " (lib.intersectLists envNames drvNames)}";

```suggestion
    checkedEnv = let
      overlappingNames = lib.intersectLists (lib.attrNames env) (lib.attrNames derivationArg);
    in
      assert lib.assertMsg (overlappingNames == [])
        "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${lib.concatStringsSep ", " overlappingNames}";
```
This avoids the leap that `lib.intersectLists` and `lib.mutuallyExclusive` need to be compatible, and fixes the repetition.

@SuperSandro2000 you missed the second usage of `*Names` in the `lib.intersectLists` calls while inlining.
