From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Mon, 27 Mar 2023 23:18:24 +0000
Message-ID: <217619.rc1149875352@nixpkgs.nixlore.dev>
In-Reply-To: <217619.patch.82086023d6b5@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev> <217619.patch.82086023d6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#discussion_r1149875352
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,46 +1,43 @@
> [...]
> +    which
>    ];
> 
>    buildInputs = [
> -    cuda_cudart
> -  ] ++ lib.optionals (lib.versionAtLeast cudaVersion "12.0.0") [
> -    cuda_cccl
> +    cuda_cccl #include <nv/target>

previously `cuda_cccl` was restricted to cudaVersion>=12. is there a reason to add it to builds for all versions?
