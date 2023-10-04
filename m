From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Wed, 04 Oct 2023 20:27:08 +0000
Message-ID: <258863.rc1346421427@nixpkgs.nixlore.dev>
In-Reply-To: <258863.patch.dcd7efd1f993@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.patch.dcd7efd1f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1346421427
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -64,28 +117,58 @@ in stdenv.mkDerivation rec {
> [...]
> +                 -lplumed -lhdf5_fortran -lhdf5_hl -lhdf5 -lgsl -lsirius -lspla -lspfft -lvdwxc \
> +                 ${lib.strings.optionalString (gpuBackend == "cuda") "-lcudart -lnvrtc -lcuda -lcublas"} \
> +                 ${lib.strings.optionalString (gpuBackend == "rocm") "-lamdhip64 -lhipfft -lhipblas -lrocblas"}
>      LDFLAGS    = \$(FCFLAGS) \$(LIBS)
>      include ${plumed}/lib/plumed/src/lib/Plumed.inc
>      EOF
> +
> +    cat arch/${arch}.${cp2kVersion}

debug code?
