From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Mon, 11 Sep 2023 15:02:30 +0000
Message-ID: <254564.rc1321691265@nixpkgs.nixlore.dev>
In-Reply-To: <254564.patch.628ce63d9c9d@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.patch.628ce63d9c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1321691265
X-GitHub-Login: cdepillabout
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

It seems like `mpi` has pkgconfig files available.

Maybe you could send a PR upstream making the .cabal files use the pkgconfig files?  That would be easier than all these overrides.  It is definitely a code smell that upstream hard-codes links to `/usr` in their `.cabal` file.

--------------------------------------------

It is strange having to override all of `librarySystemDepends`, `executableSystemDepends`, `testSystemDepends`, `extraLibraries`, and `configureFlags`.  I would have expected you to only need to override something like the `buildDepends` argument.

Also, you'll probably want to remove the `mpich` argument from the generated derivation (and possibly replace it with `mpi`?), which you can do in a PR to `cabal2nix`. (Feel free to ask if you need pointers for this)
