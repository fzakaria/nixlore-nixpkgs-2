From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 14 Jan 2023 11:45:39 +0000
Message-ID: <210685.rc1070254613@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070254613
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  juliaDepotPath = computeJuliaDepotPath requiredJuliaPackages';
> +  juliaLoadPath = computeJuliaLoadPath requiredJuliaPackages';
> +  juliaArtifacts = computeJuliaArtifacts requiredJuliaPackages';
> +
> +
> +  # Must use attrs.nativeBuildInputs before they are removed by the removeAttrs
> +  # below, or everything fails.
> +  nativeBuildInputs' = [ julia patchelf ] ++ nativeBuildInputs;

They are not actually *removed*, just handle it the same as `buildInputs` is fine.
