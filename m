From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Tue, 27 Apr 2021 19:06:07 +0000
Message-ID: <118743.rc621514554@nixpkgs.nixlore.dev>
In-Reply-To: <118743.rc621293768@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.rc621293768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r621514554
X-GitHub-Login: xworld21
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

`texlive.combine` calls [`combinePkgs`](https://github.com/NixOS/nixpkgs/blob/cf9bf19bf32f8866b19fca02705e02be204a601d/pkgs/tools/typesetting/tex/texlive/default.nix#L163), which expects `pkgs` to have already been resolved into the reflexive transitive closure of `deps`, which motivates the contorsions with the self-dependencies.
