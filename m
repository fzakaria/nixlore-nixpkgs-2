From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Tue, 27 Apr 2021 19:07:39 +0000
Message-ID: <118743.rc621516089@nixpkgs.nixlore.dev>
In-Reply-To: <118743.rc619964462@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev> <118743.rc619964462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#discussion_r621516089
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

(OTOH I might just drop the `tlType = "bin"` idea, it's too cumbersome with the current `texlive.combine`.)
