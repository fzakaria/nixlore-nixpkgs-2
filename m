From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 19 Jul 2023 18:17:00 +0000
Message-ID: <240498.rc1268490921@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266003805@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266003805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1268490921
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

I see that llvm appears to be using `pkgsTargetTarget` as well:

https://github.com/NixOS/nixpkgs/blob/c58bd8261fde336b04fb69c57171d33c7342f8a5/pkgs/top-level/all-packages.nix#L16343-L16344


But no, it does not make sense to me at this point, nor does the documentation 😩
