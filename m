From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Fri, 27 Aug 2021 09:07:55 +0000
Message-ID: <135667.rc697280101@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc696168671@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc696168671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r697280101
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1221,6 +1221,25 @@ let
> [...]
> +    # The meta::cpan version of this module has been unmaintained from 2009
> +    # This uses an updated version from the ZBar repo that works with the current ZBar library
> +    src = "${pkgs.zbar.src}/perl";
> +    postPatch = ''
> +      substituteInPlace Makefile.PL --replace "-lzbar" "-L${pkgs.zbar.lib}/lib -lzbar"
> +      rm t/Processor.t
> +    '';
> +    buildInputs =[ TestMore ExtUtilsMakeMaker ];

I've removed `TestMore` to side step confusion and added in the suggestion from @zakame and it now the Basic Evaluation Checks pass :rocket: 

What is happening here?
