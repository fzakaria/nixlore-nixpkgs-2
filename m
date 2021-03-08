From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.agate-sql: 0.5.5 -> 0.5.6
Date: Mon, 08 Mar 2021 09:32:06 +0000
Message-ID: <115388.rc589281122@nixpkgs.nixlore.dev>
In-Reply-To: <115388.rc589237897@nixpkgs.nixlore.dev>
References: <115388@nixpkgs.nixlore.dev> <115388.rc589237897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115388#discussion_r589281122
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agate-sql/default.nix b/pkgs/development/python-modules/agate-sql/default.nix
> @@ -1,15 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "16rijcnvxrvw9mmyk4228dalrr2qb74y649g1l6qifiabx5ij78s";
>    };
>  
> -  propagatedBuildInputs = [ agate sqlalchemy crate ];
> +  propagatedBuildInputs = [ agate sqlalchemy ];
> +
> +  checkInputs = [ crate nose geojson ];

setuptools tests (`python setup.py tests`) are not executed anymore because setuptools no longer supports this. An external test runner is always needed nowadays.
