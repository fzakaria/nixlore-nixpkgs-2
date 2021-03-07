From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] pythonPackages.*: switch many packages to disabledTestPaths
Date: Sun, 07 Mar 2021 21:04:09 +0000
Message-ID: <115303.rc589087963@nixpkgs.nixlore.dev>
In-Reply-To: <115303.rc589087849@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev> <115303.rc589087849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303#discussion_r589087963
X-GitHub-Login: FRidh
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

Note in practice it should cause no harm; its the exact same package after all.
