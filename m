From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Mon, 26 Apr 2021 04:27:58 +0000
Message-ID: <118743.rc619964462@nixpkgs.nixlore.dev>
In-Reply-To: <118743.patch.da77923caa25@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.patch.da77923caa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r619964462
X-GitHub-Login: zakame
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

Maybe it is more appropriate to build `LateXML.tex` as a derived package under `pkgs/tools/misc` instead (where as I understand it, we have the bulk of (La)TeX tools in?)
