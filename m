From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 19 Jul 2023 19:06:41 +0000
Message-ID: <240498.rc1268551819@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266003805@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266003805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1268551819
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -1,66 +1,175 @@
> [...]
> +{
> +  autoAddOpenGLRunpathHook,
> +  autoPatchelfHook,
> +  backendStdenv,
> +  fetchurl,
> +  lib,
> +  lndir,
> +  pkgsTargetTarget,

Also, denoting `nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform` by `pkgs`, I think `pkgs.pkgsTargetTarget` just isn't a thing, it's only `pkgs.buildPackages.pkgsTargetTarget` that makes sense
