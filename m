From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] pythonPackages.*: switch many packages to disabledTestPaths
Date: Sun, 07 Mar 2021 21:03:18 +0000
Message-ID: <115303.rc589087849@nixpkgs.nixlore.dev>
In-Reply-To: <115303.patch.4d43cfbb928a@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev> <115303.patch.4d43cfbb928a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303#discussion_r589087849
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

This is not correct, because it can result in the same package ending up in a closure twice. Note the original change was incorrect as well; tests will need to be disabled entirely for a package. An exception could be when it is a build/test time dependency only.
