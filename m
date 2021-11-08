From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tqdm: allow disabling Pandas
Date: Mon, 08 Nov 2021 14:52:50 +0000
Message-ID: <144917.rc744800195@nixpkgs.nixlore.dev>
In-Reply-To: <144917.rc744339879@nixpkgs.nixlore.dev>
References: <144917@nixpkgs.nixlore.dev> <144917.rc744339879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144917#discussion_r744800195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4631,7 +4631,7 @@ in {
>  
>    matchpy = callPackage ../development/python-modules/matchpy { };
>  
> -  mathlibtools = callPackage ../development/python-modules/mathlibtools { };
> +  mathlibtools = callPackage ../development/python-modules/mathlibtools { tqdm = callPackage ../development/python-modules/tqdm { usePandas = false; }; };

This is only allowed in pythonPackages if the packages are only used in checkInputs. Otherwise this create really strange errors like empty derivations which pass all tests.
