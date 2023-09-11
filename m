From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Mon, 11 Sep 2023 14:44:25 +0000
Message-ID: <254564.rc1321666269@nixpkgs.nixlore.dev>
In-Reply-To: <254564.patch.628ce63d9c9d@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.patch.628ce63d9c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1321666269
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1329,4 +1329,23 @@ self: super: builtins.intersectAttrs super {
>        gi-webkit2
>        gi-webkit2webextension
>        ;
> +
> +  # Default MPI flags force MPICH linking but OpenMPI runtime, thus breaking the package.
> +  # Override forces usage of correct mpi attribute, -fopenmpi-debian generically links against -lmpi
> +  inherit (lib.mapAttrs (_: overrideCabal {
> +    librarySystemDepends = [ pkgs.mpi ];

Whitespace:

```suggestion
      librarySystemDepends = [ pkgs.mpi ];
```
