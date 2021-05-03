From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Mon, 03 May 2021 17:12:59 +0000
Message-ID: <118743.rc625233883@nixpkgs.nixlore.dev>
In-Reply-To: <118743.rc619964462@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.rc619964462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r625233883
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10948,13 +10948,14 @@ let
>      };
>    };
>  
> -  LaTeXML = buildPerlPackage rec {
> +  LaTeXML = lib.recursiveUpdate (buildPerlPackage rec {

I gave up on `tlType = "bin"`. Ultimately, if LaTeXML has to depend on `dvi*`, the `makeWrapper` approach is the appropriate one. Now `makeWrapper` does not work, because `dvipng` and `dvisvgm` are not functional when not combined. But this is an issue to be addressed in `texlive.bin`, not worked around here.

Hence, no obstacle to using `passthru` here.
