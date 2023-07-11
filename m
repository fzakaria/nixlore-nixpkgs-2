From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:25:13 +0000
Message-ID: <235226.rc1259905619@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.fc84d025c6c6@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.fc84d025c6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259905619
X-GitHub-Login: SuperSandro2000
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

This is rather odd, can't we move the python build completely into pkgs.catboost?
