From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 19:58:50 +0000
Message-ID: <238456.rc1233369107@nixpkgs.nixlore.dev>
In-Reply-To: <238456.patch.fa7428470abd@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.patch.fa7428470abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233369107
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -17,6 +17,14 @@ let
>    pkgList = rec {
>      combined = combinePkgs (lib.attrValues pkgSet);
>      all = lib.filter pkgFilter combined;
> +    licenses = lib.foldl (acc: pkg:
> +      let lic = pkg.meta.license or [];
> +          licenselist = if builtins.isList lic
> +                    then lic
> +                    else [ lic ];

```suggestion
          licenselist = lib.toList;
```
