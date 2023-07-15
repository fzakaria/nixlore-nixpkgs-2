From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypre: init at 2.28.0, add as a dependency to petsc
Date: Sat, 15 Jul 2023 21:45:53 +0000
Message-ID: <240611.rc1264574679@nixpkgs.nixlore.dev>
In-Reply-To: <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
References: <240611@nixpkgs.nixlore.dev> <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240611#discussion_r1264574679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [ mpi blas lapack ];
> +  checkInputs = lib.optionals (mpi.pname == "openmpi") [ openssh ];
> +
> +  cmakeDir = "../src";
> +  cmakeFlags = [
> +    "-DHYPRE_BUILD_TESTS=ON"
> +    "-DHYPRE_ENABLE_HYPRE_BLAS=OFF"
> +    "-DHYPRE_ENABLE_HYPRE_LAPACK=OFF"

Are those the flags for using vendored libraries or what do they turn off?
