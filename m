From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 10:30:50 +0000
Message-ID: <256230.rc1387804986@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1387804986
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -0,0 +1,89 @@
> [...]
> +    config.hardware.opengl.package
> +  ] ++ config.hardware.opengl.extraPackages;
> +
> +  defaults = {
> +    opengl.onFeatures = package.allowedPatterns.opengl.onFeatures;
> +    opengl.paths = package.allowedPatterns.opengl.paths ++ driverPaths;
> +    cuda.onFeatures = package.allowedPatterns.cuda.onFeatures;
> +    cuda.paths = package.allowedPatterns.cuda.paths ++ driverPaths;

For instance, and it doesn't *have* to be done in this PR, but ROCm features/paths would go well here I believe.
[amdvlk/test.nix](https://github.com/NixOS/nixpkgs/blob/18e76671a16cebf6bcf52d9196d25a5a9f8c9ad7/pkgs/development/libraries/amdvlk/test.nix)
[clr/test-rocm-smi.nix](https://github.com/NixOS/nixpkgs/blob/18e76671a16cebf6bcf52d9196d25a5a9f8c9ad7/pkgs/development/rocm-modules/5/clr/test-rocm-smi.nix)
