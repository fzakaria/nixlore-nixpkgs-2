From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Fri, 08 Jan 2021 02:21:07 +0000
Message-ID: <108186.rc553703258@nixpkgs.nixlore.dev>
In-Reply-To: <108186.rc550838116@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.rc550838116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r553703258
X-GitHub-Login: PlushBeaver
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

Modified nix support patch, so that setup.py picks up NIX_BUILD_CORES and enableParallelBuilding just works.
