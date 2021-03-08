From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.datashader: 0.11.1 -> 0.12.0
Date: Mon, 08 Mar 2021 07:48:52 +0000
Message-ID: <115360.rc589225083@nixpkgs.nixlore.dev>
In-Reply-To: <115360.patch.e769eec5f142@nixpkgs.nixlore.dev>
References: <115360@nixpkgs.nixlore.dev> <115360.patch.e769eec5f142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115360#discussion_r589225083
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1656,7 +1656,9 @@ in {
>  
>    datasette = callPackage ../development/python-modules/datasette { };
>  
> -  datashader = callPackage ../development/python-modules/datashader { };
> +  datashader = callPackage ../development/python-modules/datashader {
> +    dask = self.dask.override { withExtraComplete = true; };

This change needs to be undone. This will lead to closures with the same package twice but slightly different.
