From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Mon, 03 May 2021 17:15:37 +0000
Message-ID: <118743.rc625235427@nixpkgs.nixlore.dev>
In-Reply-To: <118743.rc621293768@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.rc621293768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r625235427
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

I dropped the dependencies https://github.com/NixOS/nixpkgs/pull/118743#discussion_r625233883 so now it's plain `pkgs = [ LaTeXML.tex ]`.
