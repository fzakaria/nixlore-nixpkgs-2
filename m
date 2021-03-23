From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Tue, 23 Mar 2021 15:34:51 +0000
Message-ID: <117161.rc599684016@nixpkgs.nixlore.dev>
In-Reply-To: <117161.patch.003af12c96f3@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.patch.003af12c96f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599684016
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10955,11 +10955,12 @@ let
> [...]
>      };
> -    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent PodParser TextUnidecode XMLLibXSLT ];
> +    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent PerlMagick PodParser TextUnidecode XMLLibXSLT ];
>      preCheck = ''
>        rm t/931_epub.t # epub test fails
>      '';
>      nativeBuildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;
> +    buildInputs = [ pkgs.makeWrapper ];

This should have gone to `nativeBuildInputs` as well.
