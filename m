From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] pythonPackages.*: switch many packages to disabledTestPaths
Date: Mon, 08 Mar 2021 15:34:05 +0000
Message-ID: <115303.rc589514942@nixpkgs.nixlore.dev>
In-Reply-To: <115303.rc589087849@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev> <115303.rc589087849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303#discussion_r589514942
X-GitHub-Login: jonringer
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

was trying to do the pytest / hypothesis DAG, however, they just use each other for test dependencies, so they don't leak. Yea, I should just have always disabled tests.
