From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Fri, 22 Sep 2023 12:39:49 +0000
Message-ID: <254564.rc1334326488@nixpkgs.nixlore.dev>
In-Reply-To: <254564.rc1321691265@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.rc1321691265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1334326488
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

Alright, I'm second maintainer now and we have a new version on Hackage https://hackage.haskell.org/package/mpi-hs-0.7.3.0

Do we need to wait for the next Hackage update?
