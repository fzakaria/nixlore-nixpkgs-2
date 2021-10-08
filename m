From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: avoid sorting on store paths (fix CA stability)
Date: Fri, 08 Oct 2021 21:39:46 +0000
Message-ID: <140619.rc725314466@nixpkgs.nixlore.dev>
In-Reply-To: <140619.patch.832c5d5cf334@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev> <140619.patch.832c5d5cf334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619#discussion_r725314466
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -33,10 +33,11 @@ let
> [...]
> -  uniqueStrings = list: lib.sort (a: b: a < b) (lib.unique list);
> +  sortedByPN = pkgs: lib.sort (a: b: a.pname < b.pname) pkgs;
> +  sortedUniqueStrings = list: lib.sort (a: b: a < b) (lib.unique list);
> 
> -  mkUniqueOutPaths = pkgs: uniqueStrings
> -    (map (p: p.outPath) (builtins.filter lib.isDerivation pkgs));
> +  mkUniqueOutPaths = pkgs: lib.unique
> +    (map (p: p.outPath) (sortedByPN (builtins.filter lib.isDerivation pkgs)));

```suggestion
  mkUniqueOutPaths = pkgs: lib.unique
    (map (p: p.outPath) (builtins.filter lib.isDerivation pkgs));
```
There is no need to sort the paths, as far as I can tell (and test).
