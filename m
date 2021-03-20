From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Sat, 20 Mar 2021 23:24:30 +0000
Message-ID: <117045.rc598182043@nixpkgs.nixlore.dev>
In-Reply-To: <117045@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#discussion_r598182043
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2640,6 +2640,8 @@ in {
>  
>    geojson-client = callPackage ../development/python-modules/geojson-client { };
>  
> +  geomag = callPackage ../development/python-modules/geomag { };

You appear to be putting a fork (albeit a more actively-developed one) into the global python package namespace. This could be confusing for anyone who expects geomag to be the upstream version which appears in pypi, or awkward if somebody wants to package something in the future which depends on upstream geomag.

Not saying we _can't_ have rinigus' geomag as pythonPackages.geomag, but it's worth thinking through carefully.
