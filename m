From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 09:14:28 +0000
Message-ID: <258863.rc1347075393@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346420293@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346420293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347075393
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -64,28 +117,58 @@ in stdenv.mkDerivation rec {
> [...]
>                   -ftree-vectorize -funroll-loops -msse2 \
>                   -std=f2008 \
>                   -fopenmp -ftree-vectorize -funroll-loops \
> +                 -I${libint}/include ${lib.optionalString enableElpa "$(pkg-config --variable=fcflags elpa)"} \
> +                 -I${sirius}/include/sirius \
>                   -I${lib.getDev libxc}/include -I${lib.getDev libxsmm}/include \
> -                 -I${libint}/include ${lib.optionalString enableElpa "$(pkg-config --variable=fcflags elpa)"}
> +                 ${lib.strings.optionalString enableSSE41 "-msse4_1"} \

> The mechanism to do so correctly is directly supported by Nixpkgs and used in a handful, although not an enormous amount, of places.

The places where I have used these flags, I have only used them set configure/cmake flags, but not to directly set gcc flags.

>  It shouldn't be necessary to utilise NixOS-QChem for a package that is upstream to get good performance.

Agreed, but I think this is the wrong place here. This should be fixed on another level, so that it becomes a more general valid solution. Adding this many gcc optimization flags to every package is not sustainable. I would remove them here and rather start the discussion of how to solve the problem properly on a nixpkgs wide basis.

> The last aspect is, that the override of stdenv feels somewhat hacky too me.

It actually is not even that hacky. Moreover, this is the purpose of NixOS-QChem, to implement solutions quickly, that are not fully up nixpkgs standard.

> Currently, with config.qchem.optArch we are basically replicating what localSystem.gcc.arch and localSystem.gcc.tune are doing.

There is actually fine difference here: if you use set localSystem.gcc.arch, you get a complete mass rebuild, which even rebuilds stdenv with the new flags. The last time I tried this, it failed to build (you would need to fix a bunch of packages that are dependencies but not very relevant.). If I remember correctly, you then also have built a new architecture (based on what arch you set) you are effectively now cross compiling.
The config.qchem.optArch solution is more granular, it only injects the gcc flags into the environment but does not require a rebuild of stdenv.
