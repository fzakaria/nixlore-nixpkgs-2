From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Mon, 23 Oct 2023 15:53:28 +0000
Message-ID: <254564.rc1368907190@nixpkgs.nixlore.dev>
In-Reply-To: <254564.rc1321691265@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.rc1321691265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1368907190
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1329,4 +1329,23 @@ self: super: builtins.intersectAttrs super {
> [...]
> +      executableSystemDepends = [ pkgs.mpi ];
> +      testSystemDepends = with pkgs; [ mpi openssh mpiCheckPhaseHook ];
> +      extraLibraries = [ pkgs.mpi ];
> +      configureFlags = [
> +        "--extra-include-dirs=${pkgs.mpi}/include"
> +        "--extra-lib-dirs=${pkgs.mpi}/lib"
> +        "-fopenmpi-debian" # This links against "-lmpi" and also works for MPICH
> +      ];

Alright, understandable. I came up with a different solution (and pushed it), but have to admit it feels somewhat hacky. As the expression is generated from the default flags, formally `mpi-hs` always has `ompi` (OpenMPI) as pkg-config dependency. However, the purpose here is exactly to make the tests pass and make it work with the other MPI implementations. Thus, I'm now changing cabal flags via `enableCabalFlag` and `disableCabalFlag` and override `ompi` to always use `pkgs.mpi`. However, the pkg-config dependency should of course correctly be `mpich` or `mvapich` in the other cases. But this seems a formality. Please have another look and let me know what you think :)
