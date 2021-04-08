From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Thu, 08 Apr 2021 09:04:48 +0000
Message-ID: <118743.rc609479813@nixpkgs.nixlore.dev>
In-Reply-To: <118743.patch.da77923caa25@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.patch.da77923caa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r609479813
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10973,7 +10974,15 @@ let
> [...]
>          wrapProgram $out/bin/$file --prefix PATH : ${lib.makeBinPath [ pkgs.ghostscript pkgs.potrace ]}
>        done
> +      # do NOT pass TEXMF=$tex in makeMakerFlags, or the build will (try to) launch mktexlsr
> +      # instead, install the TeX styles manually
> +      install -d -m 755 $tex/tex/latex/latexml
> +      install -m 644 blib/lib/LaTeXML/texmf/*.sty $tex/tex/latex/latexml
>      '';
> +    passthru.texStyles = LaTeXML.tex // { tlType = "run"; pkgs = [ LaTeXML.texStyles ]; };

On second thought, it's better if `LaTeXML.tex` gets the `tlType = "run"` attribute, rather than `LaTeXML.texStyles`.
