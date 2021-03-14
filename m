From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] pythonPackages.*: switch many packages to disabledTestPaths
Date: Sun, 14 Mar 2021 16:35:27 +0000
Message-ID: <115365.rc593926998@nixpkgs.nixlore.dev>
In-Reply-To: <115365.patch.289e1bfbfdc3@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev> <115365.patch.289e1bfbfdc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365#discussion_r593926998
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4395,7 +4395,9 @@ in {
>  
>    nbconflux = callPackage ../development/python-modules/nbconflux { };
>  
> -  nbconvert = callPackage ../development/python-modules/nbconvert { };
> +  nbconvert = callPackage ../development/python-modules/nbconvert {
> +    nbclient = self.nbclient.override { doCheck = false; };

Could do with the "avoid recursion" comment left here but :shrug:
