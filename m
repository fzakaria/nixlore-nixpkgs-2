From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 13:06:06 +0000
Message-ID: <135667.rc695732487@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc695726549@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc695726549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695732487
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1221,6 +1221,23 @@ let
>      };
>    };
>  
> +  BarcodeZBar = buildPerlPackage {
> +    pname = "Barcode-ZBar";
> +    version = "0.04";
> +    src = "${zbar.src}/perl";

The metacpan module was last updated in 2009 and uses a zbar version from that time (before it was forked onto github).

The changes in the github repo are to update the module so that it works with the current version.

Unfortunately it doesn't seem like the cpan maintainer is around anymore, not sure how cpan modules work exactly but could the current maintainer of zbar take ownership of that? Or would it be better to suggest that he makes a new cpan module (similar to graphviz and graphviz2)?
