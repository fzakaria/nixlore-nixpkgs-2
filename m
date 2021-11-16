From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: cleanup and fix darwin build
Date: Tue, 16 Nov 2021 08:37:12 +0000
Message-ID: <146197.rc750032082@nixpkgs.nixlore.dev>
In-Reply-To: <146197.rc749937779@nixpkgs.nixlore.dev>
References: <146197@nixpkgs.nixlore.dev> <146197.rc749937779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146197#discussion_r750032082
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29495,7 +29495,7 @@ with pkgs;
>    digibyte = libsForQt514.callPackage ../applications/blockchains/digibyte { withGui = true; };
>    digibyted = callPackage ../applications/blockchains/digibyte { withGui = false; };
>  
> -  dogecoin  = callPackage ../applications/blockchains/dogecoin {
> +  dogecoin  = libsForQt5.callPackage ../applications/blockchains/dogecoin {
>      boost = boost165;
>      withGui = true;
>    };

`dogecoind` is just a daemon without GUI, so it shouldn't require this. It's the same situation as with the `bitcoin` and `bitcoind`
