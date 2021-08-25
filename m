From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 14:24:57 +0000
Message-ID: <135667.rc695806783@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc695726549@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc695726549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695806783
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

The packages build fine for me too, however the basic evaluation checks fail with:
```
...
2021-08-25T14:05:55.8834116Z checking Nixpkgs on aarch64-darwin
2021-08-25T14:06:35.4812678Z error: while querying the derivation named 'perl5.32.1-Barcode-ZBar-0.04pre':
2021-08-25T14:06:35.4815914Z while evaluating the attribute '__impureHostDeps' of the derivation 'perl5.32.1-Barcode-ZBar-0.04pre' at /nix/store/jzigajkia0hjyjq1xakyfkcpisxqfdfm-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
2021-08-25T14:06:35.4829281Z while evaluating anonymous function at /nix/store/jzigajkia0hjyjq1xakyfkcpisxqfdfm-source/pkgs/stdenv/generic/make-derivation.nix:188:32, called from /nix/store/jzigajkia0hjyjq1xakyfkcpisxqfdfm-source/pkgs/stdenv/generic/make-derivation.nix:188:17:
2021-08-25T14:06:35.4832733Z while evaluating 'chooseDevOutputs' at /nix/store/jzigajkia0hjyjq1xakyfkcpisxqfdfm-source/lib/attrsets.nix:500:22, called from undefined position:
2021-08-25T14:06:35.4835556Z undefined variable 'TestMore' at /nix/store/jzigajkia0hjyjq1xakyfkcpisxqfdfm-source/pkgs/top-level/perl-packages.nix:1234:20
2021-08-25T14:06:35.5536880Z builder for '/nix/store/6cy9172l569fpkylir23939kianysr7j-nixpkgs-release-checks.drv' failed with exit code 1
2021-08-25T14:06:35.5735589Z error: build of '/nix/store/6cy9172l569fpkylir23939kianysr7j-nixpkgs-release-checks.drv' failed
2021-08-25T14:06:35.5783136Z ##[error]Process completed with exit code 100.
```
https://github.com/NixOS/nixpkgs/pull/135667/checks?check_run_id=3422793076

I'm not sure why it fails, but could be an issue with the action or the platform it's running on. (TestMore correctly points to null as it's a part of core)
