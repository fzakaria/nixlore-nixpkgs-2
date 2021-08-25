From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 13:20:42 +0000
Message-ID: <135667.rc695744996@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc695726549@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc695726549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695744996
X-GitHub-Login: stigtsp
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

So Barcode-ZBar 0.04 on CPAN is not the same as `${zbar.src}/perl` ?
 
`NetServerSSPrefork` was a similar case where the we went for an updated version from the authors repo, instead of the latest on CPAN. I suggest marking the version like "0.04pre" or "unstable-YYYY-MM-DD" if the CPAN version can't be used.
