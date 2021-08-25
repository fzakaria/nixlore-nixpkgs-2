From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 13:14:32 +0000
Message-ID: <135667.rc695739665@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc695726549@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc695726549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695739665
X-GitHub-Login: zakame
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

Yes, there is a process for adopting CPAN modules outlined in http://neilb.org/2013/07/24/adopt-a-module.html that upstream can do - I'd be happy to lend a hand and talk to the CPAN admins if needed :muscle: 

It is also possible to make a new `Barcode::ZBar2` dist like what GraphViz did - the namespace changes will be necessary due to how CPAN arranges ownership of namespaces, if not taking the adoption route.
