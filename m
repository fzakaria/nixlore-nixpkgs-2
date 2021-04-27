From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Tue, 27 Apr 2021 14:58:48 +0000
Message-ID: <118743.rc621293768@nixpkgs.nixlore.dev>
In-Reply-To: <118743.patch.da77923caa25@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.patch.da77923caa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r621293768
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10973,11 +10974,21 @@ let
> [...]
>      meta = {
>        description = "Transforms TeX and LaTeX into XML/HTML/MathML";
>        license = lib.licenses.free;
>      };
> +  }) {
> +    tlType = "bin";
> +    pkgs = [ LaTeXML LaTeXML.tex ] ++
> +      (builtins.concatMap (builtins.getAttr "pkgs") (with pkgs.texlive; [ dvipng dvisvgm ]));

```suggestion
      (with pkgs.texlive; dvipng.pkgs ++ dvisvgm.pkgs);
```
