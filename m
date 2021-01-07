From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Thu, 07 Jan 2021 23:27:28 +0000
Message-ID: <108186.rc553652115@nixpkgs.nixlore.dev>
In-Reply-To: <108186.rc550838116@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.rc550838116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r553652115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  setupPyBuildFlags = [ "--with-ymake=no" ];
> +  CUDA_ROOT = lib.optional withCuda cudatoolkit;
> +
> +  # Tests use custom "ya" tool, not yet supported.
> +  dontUseSetuptoolsCheck = true;
> +
> +  # Would use setup.py --parallel=..., but setupPyBuildFlags are quoted.
> +  MAKEFLAGS = "-j$(NIX_BUILD_CORES)";

NIX_BUILD_CORE is a global variable by nix and not a command. Maybe the space is not optional like I thought but the () are definitely to much here. Maybe your nix-build-cores settings is wrong.
