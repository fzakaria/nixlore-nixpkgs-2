From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Sun, 29 Oct 2023 16:24:57 +0000
Message-ID: <254564.rc1375468336@nixpkgs.nixlore.dev>
In-Reply-To: <254564.rc1375464755@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.rc1375464755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1375468336
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1342,4 +1342,24 @@ self: super: builtins.intersectAttrs super {
> [...]
> +        mpiImpl = pkgs.mpi.pname;
> +        disableUnused = with builtins; map disableCabalFlag (filter (n: n != mpiImpl) validMpi);
> +     in lib.pipe
> +          (super.mpi-hs_0_7_3_0.override { ompi = pkgs.mpi; })
> +          ( [ (addTestToolDepends [ pkgs.openssh pkgs.mpiCheckPhaseHook ]) ]
> +            ++ disableUnused
> +            ++ lib.optional (builtins.elem mpiImpl validMpi) (enableCabalFlag mpiImpl)
> +          );

Luckily not! :) If none of the flags is true, mpi-hs will try to generically link against libmpi, see here https://github.com/eschnett/mpi-hs/blob/master/package.yaml#L89
This actually works for all three MPI implementations, too. If even this **would** fail (which it luckily doesn't) the test suite would not pass.
