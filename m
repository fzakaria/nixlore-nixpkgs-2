From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 14 Jan 2023 11:54:28 +0000
Message-ID: <210685.rc1070255496@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070255496
X-GitHub-Login: NickCao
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

I'm thinking of adding a setup-hook to julia packages, so that adding them to `nativeBuildInputs` or `buildInputs` makes julia automatically picking them up, just like python packages do.
