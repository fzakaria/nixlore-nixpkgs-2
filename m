From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Mon, 09 Oct 2023 09:16:32 +0000
Message-ID: <254564.rc1350048395@nixpkgs.nixlore.dev>
In-Reply-To: <254564.rc1321691265@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.rc1321691265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1350048395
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

Alright, so mpi-hs 0.7.3.0 has landed in #259060, although as `mpi-hs_0_7_3_0`. I was thinking `mpi-hs` should be somewhat like 

```nix
let addMpiHsTestDeps = drv: addTestToolDepends
      [ pkgs.openssh pkgs.mpiCheckPhaseHook ]
      drv;
in mpi-hs = addMpiHsTestDeps (
          if pkgs.mpi.pname == "openmpi"
          then callCabal2nixWithOptions "mpi-hs" mpi-hs_src "-fopenmpi -f-mpich -f-mvapich" { ompi = pkgs.mpi; }
          else if pkgs.mpi.pname == "mpich"
          then callCabal2nixWithOptions "mpi-hs" mpi-hs_src "-f-openmpi -fmpich -f-mvapich" { mpich = pkgs.mpi; }
          else if pkgs.mpi.pname == "mvapich2"
          then callCabal2nixWithOptions "mpi-hs" mpi-hs_src "-f-openmpi -f-mpich -fmvapich" { mvapich2 = pkgs.mpi; }
          else callCabal2nixWithOptions "mpi-hs" mpi-hs_src "-f-openmpi -f-mpich -f-mvapich" { mpi = pkgs.mpi; }
        );
```
However, I think I don't really understand how to call a package in this infrastructure with options. I couldn't find another place where `callCabal2nixWithOptions` is used in the haskell infrastructure within nixpkgs. Also what to do with mpi-hs vs mpi-hs_0_7_3_0? :)
