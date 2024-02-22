From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrometry.net: init at 0.94
Date: Thu, 22 Feb 2024 20:37:35 +0000
Message-ID: <225856.rc1499906920@nixpkgs.nixlore.dev>
In-Reply-To: <225856.patch.01423cde0aa2@nixpkgs.nixlore.dev>
References: <225856@nixpkgs.nixlore.dev> <225856.patch.01423cde0aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225856#discussion_r1499906920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astrometry-net/package.nix b/pkgs/by-name/as/astrometry-net/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = FinalAttr.pname;
> +    rev = FinalAttr.version;
> +    hash = "sha256-/g9cqgcoxYQAmSdNrdAN/ZkQBu2xynOFYzfZnhKgKF8=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ python3 cairo netpbm libpng libjpeg zlib bzip2 swig cfitsio gsl ];
> +  propagatedBuildInputs = with python3.pkgs; [ numpy ];

Please use a python wrapper instead of propagating a package
