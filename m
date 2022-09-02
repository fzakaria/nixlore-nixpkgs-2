From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Fri, 02 Sep 2022 21:17:00 +0000
Message-ID: <188575.rc962019856@nixpkgs.nixlore.dev>
In-Reply-To: <188575.rc960636340@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.rc960636340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r962019856
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -72,16 +72,9 @@ let
> [...]
> -      };
> -    });
> -  });
> +  # keep the scope, as it is used throughout the derivation and tests
> +  # this also makes potential future overrides easier
> +  pythonPackages = python3.pkgs;
>  
>  in

If you just interpolate a package directly into builder sh like that, the package will come from `pkgsHostTarget` (the package set corresponding to `buildInputs`).  This is incorrect if the package is to be run on the build machine during the build, so **you should never do direct interpolation for build dependencies without explicitly going through the proper package set (e.g. `pkgsBuildHost`)**.  So instead you should add sphinx to `nativeBuildInputs`, and run it from `PATH` during `preBuild`.
