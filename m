From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 09:12:21 +0000
Message-ID: <258863.rc1347072539@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346427086@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346427086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347072539
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/spla/default.nix b/pkgs/development/libraries/science/math/spla/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ++ lib.optionals (gpuBackend == "rocm") [ hip rocblas rocblas ]
> +  ;
> +
> +  propagatedBuildInputs = [ mpi ];
> +
> +  cmakeFlags = [
> +    "-DSPLA_OMP=ON"
> +    "-DSPLA_GPU_BACKEND=OFF"

It actually did not as later arguments to cmake override prior ones. Was still a leftover, though.
