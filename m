From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 08:44:35 +0000
Message-ID: <258863.rc1347034038@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346423609@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346423609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347034038
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/sirius/default.nix b/pkgs/development/libraries/science/chemistry/sirius/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ++ lib.optionals (gpuBackend == "rocm") [
> +    "-DUSE_ROCM=ON"
> +    "-DHIP_ROOT_DIR=${hip}"
> +  ];
> +
> +  doCheck = true;
> +
> +  # Can not run parallel checks generally as it requires exactly multiples of 4 MPI ranks

Yes, this is not a ressource problem. Instead the test suite is complaining that, depending on `NIX_BUILD_CORES` it cannot divide the given number of ranks by 4.
