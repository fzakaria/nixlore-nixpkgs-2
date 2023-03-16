From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plumed: init at 2.8.2
Date: Thu, 16 Mar 2023 13:05:39 +0000
Message-ID: <221301.rc1138629556@nixpkgs.nixlore.dev>
In-Reply-To: <221301.patch.09b52c631a75@nixpkgs.nixlore.dev>
References: <221301@nixpkgs.nixlore.dev> <221301.patch.09b52c631a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221301#discussion_r1138629556
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -77,8 +80,11 @@ in stdenv.mkDerivation rec {
>                   -lxcf03 -lxc -lxsmmf -lxsmm -lsymspg \
>                   -lint2 -lstdc++ -lvori \
>                   -lgomp -lpthread -lm \
> -                 -fopenmp ${lib.optionalString enableElpa "$(pkg-config --libs elpa)"}
> +                 -fopenmp ${lib.optionalString enableElpa "$(pkg-config --libs elpa)"} \
> +                 -lz -ldl -lstdc++ ${lib.optionalString (mpi.pname == "openmpi") "-lmpi_cxx -lrt"} \

```suggestion
                 -lz -ldl -lstdc++ ${lib.optionalString (mpi.pname == "openmpi") "$(mpicxx --showme:link)"} \
```
