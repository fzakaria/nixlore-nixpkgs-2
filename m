From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Tue, 27 Apr 2021 19:05:59 +0000
Message-ID: <118743.rc621514478@nixpkgs.nixlore.dev>
In-Reply-To: <118743.rc621294845@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.rc621294845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r621514478
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10948,13 +10948,14 @@ let
> [...]
> +  LaTeXML = lib.recursiveUpdate (buildPerlPackage rec {
>      pname = "LaTeXML";
>      version = "0.8.5";
>      src = fetchurl {
>        url = "mirror://cpan/authors/id/B/BR/BRMILLER/${pname}-${version}.tar.gz";
>        sha256 = "0dr69rgl4si9i9ww1r4dc7apgb7y6f7ih808w4g0924cvz823s0x";
>      };
> +    outputs = [ "out" "tex" ];

Indeed, it's the same pattern used in `auctex` and `noweb`.
