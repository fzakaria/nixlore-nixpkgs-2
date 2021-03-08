From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] pythonPackages.*: switch many packages to disabledTestPaths
Date: Mon, 08 Mar 2021 11:58:48 +0000
Message-ID: <115303.rc589369618@nixpkgs.nixlore.dev>
In-Reply-To: <115303.rc589087849@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev> <115303.rc589087849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303#discussion_r589369618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4364,7 +4364,9 @@ in {
>  
>    nbconflux = callPackage ../development/python-modules/nbconflux { };
>  
> -  nbconvert = callPackage ../development/python-modules/nbconvert { };
> +  nbconvert = callPackage ../development/python-modules/nbconvert {
> +    nbclient = self.nbclient.override { doCheck = false; };

It was introduced in https://github.com/NixOS/nixpkgs/commit/113083c7ebb7bb1921ea0195f9e0661e657fda7f by you and jonringer. I am not sure how to fix this properly. If you can give me some hint I could try to fix this.
