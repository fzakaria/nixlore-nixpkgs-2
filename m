From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Mon, 10 Jul 2023 00:23:07 +0000
Message-ID: <236274.rc1257581260@nixpkgs.nixlore.dev>
In-Reply-To: <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1257581260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # one could add --hipsycl-targets='omp;hip' here, but I guess this is best left to the user
> +  postFixup =
> +    if rocmSupport then ''
> +      wrapProgram $out/bin/syclcc-clang \
> +        --prefix PATH : ${lib.makeBinPath [ python3 ]} \
> +        --add-flags "-L${llvmPackages_15.openmp}/lib" \
> +        --add-flags "-I${llvmPackages_15.openmp.dev}/include" \
> +        --add-flags "--rocm-device-lib-path=${rocm-device-libs}/amdgcn/bitcode"

We only need to make those flags conditional
