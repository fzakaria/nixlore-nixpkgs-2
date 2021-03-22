From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Mon, 22 Mar 2021 20:27:53 +0000
Message-ID: <117161.rc599051188@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599051188
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10968,6 +10969,11 @@ let
>          shortenPerlShebang "$file"
>        done
>      '';
> +    postInstall = ''
> +      for file in latexmlc latexmlmath latexmlpost ; do
> +        wrapProgram $out/bin/$file --prefix PATH : ${lib.makeBinPath [ pkgs.ghostscript pkgs.potrace ]}

@veprbl ...is this too roundabout?
```nix
propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent PodParser TextUnidecode XMLLibXSLT
  (pkgs.perlPackages.override { pkgs = pkgs // { imagemagick = pkgs.imagemagickBig; }; }).PerlMagick ];
```
I confirm it does the job for the ghostscript dependency, but this would make LaTeXML the first and only package overriding all of perlPackages *within* perlPackages. And yet I can't see another self contained way – you can't simply override `buildInputs` in PerlMagick, you would have to rewrite most of its derivation.

What about a new PerlMagickBig (separate PR of course)? Even just to ensure that ikiwiki and LaTeXML end up using the same PerlMagick. I can't quite tell if they are getting different copies of the overridden PerlMagick.

It appears I am once again out of my depth. I really thought this would be a simple patch...
