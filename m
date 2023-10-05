From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 08:43:16 +0000
Message-ID: <258863.rc1347032282@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346420293@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346420293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347032282
X-GitHub-Login: sheepforce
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

Hm I know and I was thinking about this, too. However, I am in favour of writing this boiler plate here. The mechanism to do so correctly is directly supported by Nixpkgs and used in a handful, altough not an enormous amount, of places. Furthermore I am in favour having a performant version of stuff we've upstreamed in also in Nixpkgs. It shouldn't be necessary to utilise NixOS-QChem for a package that is upstream to get good performance. The last aspect is, that the override of stdenv feels somewhat hacky too me. Currently, with `config.qchem.optArch` we are basically replicating what `localSystem.gcc.arch` and `localSystem.gcc.tune` are doing. I would be in favour of using this mechanism instead of `config.qchem.optArch` and use optimisation flags where available instead of the stdenv override.
