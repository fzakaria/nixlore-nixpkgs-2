From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 09 Sep 2023 01:16:15 +0000
Message-ID: <235226.rc1320449482@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259905619@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259905619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1320449482
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1653,7 +1653,12 @@ self: super: with self; {
> [...]
>  
> -  catboost = callPackage ../development/python-modules/catboost { };
> +  catboost = callPackage ../development/python-modules/catboost {
> +    catboost = pkgs.catboost.override {
> +      enablePython = true;
> +      python3 = python;
> +    };
> +  };

We could perhaps build python packages in one derivation, but it would increase complexity and be inefficient with long builds each time, even if we only change the python package.

I switched to python3Packages as input instead of python3, as many other packages do.
