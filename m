From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 09:47:58 +0000
Message-ID: <210685.rc1071031553@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070255496@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070255496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1071031553
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    export JULIA_LOAD_PATH=$out/share/julia/packages:${juliaLoadPath}:$JULIA_LOAD_PATH
> +    export JULIA_DEPOT_PATH=$out/share/julia:${julia}/share/julia:${juliaDepotPath}
> +
> +    mkdir -p $out/share/julia/artifacts
> +    for path in ${lib.concatMapStringsSep " " (p: p + "/share/julia/artifacts/*") juliaArtifacts}; do
> +        ln -s $path $out/share/julia/artifacts/$(basename $path);
> +    done

Extending `JULIA_LOAD_PATH` and `JULIA_DEPOT_PATH` is not necessary, the paths are already set correctly. The problem is that Julia packages needs to find artifacts at runtime where they expect them to be. They are considered an integral part of a package and will not look further for them. Here an example of what happens without the links together with the value of the variables
```bash
building
-----------------------------------------------------------------
JULIA_LOAD_PATH /nix/store/wrx24lhc9bkjmy11qcis1qk6yln60nsa-julia-bin-1.8.5-Libgpg_error_jll-1.42.0+0/share/julia/packages:/nix/store/5vma1vamv4wwy7dkd6c9px6xakc1x4f4-julia-bin-1.8.5-Libgpg_error_jll-Libgpg_error-1.42.0+0/share/julia/packages:/nix/store/vbmidfsrv01x3j064sishjwx4wa34qbg-julia-bin-1.8.5-JLLWrappers-1.4.1/share/julia/packages:>
JULIA_DEPOT_PATH /nix/store/wrx24lhc9bkjmy11qcis1qk6yln60nsa-julia-bin-1.8.5-Libgpg_error_jll-1.42.0+0/share/julia:/nix/store/ni43v8pp9pg65my53wbcv94mzc0rplpc-julia-bin-1.8.5/share/julia:/nix/store/5vma1vamv4wwy7dkd6c9px6xakc1x4f4-julia-bin-1.8.5-Libgpg_error_jll-Libgpg_error-1.42.0+0/shared/julia:/nix/store/vbmidfsrv01x3j064sishjwx4wa34qbg>
-----------------------------------------------------------------
/nix/store/wrx24lhc9bkjmy11qcis1qk6yln60nsa-julia-bin-1.8.5-Libgpg_error_jll-1.42.0+0/share/julia/packages/Libgpg_error_jll /build/Libgpg_error_jll
ERROR: InitError: Artifact "Libgpg_error" was not installed correctly. Try `using Pkg; Pkg.instantiate()` to re-install all missing resources.
Stacktrace:
```
