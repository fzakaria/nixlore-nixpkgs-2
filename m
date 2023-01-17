From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Tue, 17 Jan 2023 07:40:26 +0000
Message-ID: <210685.rc1071852565@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070255626@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070255626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1071852565
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  # Patch interpreter of bundled binary files
> +  postFixup = if isJuliaArtifact  then ''
> +    if [[ -d "$out"/share/julia/artifacts/${attrs.juliaPath}/bin ]]; then
> +      for fn in $out/share/julia/artifacts/${attrs.juliaPath}/bin/*; do
> +          isELF $fn && patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $fn || true
> +      done;
> +    fi

Sorry, clicked the wrong button and didn't record my comment.
AFAIK there are no system dependencies. Julia distributes everything and wraps binaries. See https://github.com/JuliaPackaging/JLLWrappers.jl
