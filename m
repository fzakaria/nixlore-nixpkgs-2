From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Mon, 11 Sep 2023 15:15:05 +0000
Message-ID: <254564.rc1321709959@nixpkgs.nixlore.dev>
In-Reply-To: <254564.rc1321691265@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.rc1321691265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1321709959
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

> Maybe you could send a PR upstream making the .cabal files use the pkgconfig files? 

I can try tomorrow and will link. But the upstream project seems a little inactive, last commit is from beginning 2020, so let's see :)

`configureFlags` in the current setup is required to get the `-fopenmpi-debian` flag, which actually allow to link generically against `-lmpi` working for all major MPI implementations.

Wrt to the other overrides it is very well possible that I'm not understanding the haskell setup in nixpkgs well enough and maybe you can give me some hints there and comment on them? :slightly_smiling_face: 

- I've added mpi it to `executableSystemDepends` as the `mpiexec` executable will be required at runtime for every programme and library using `mpi-hs` packages
- I think `mpi` is not passed properly to the generated derivation. As far as I understand, `cabal2nix` is called first and determines which packages are passed to the nix expression building the actual haskell package, correct? I think at this stage `mpich` is still passed, because this is the default flag in the cabal file. Thus, when I override the `configureFlags` later to use `-fopenmpi-debian`, which switches to `mpi` instead of the `mpich` dependency, `mpich` is already passed because it happened a stage earlier. Do I understand this correctly? :grimacing: 
- Is it enough to just pass `pkgs.mpi` to `buildDepends`? During building `-lmpi` is required, for compilation probably the `mpicc` compiler wrapper and during the test phase **and** runtime `mpiexec`.
