From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 19 Jul 2023 19:03:55 +0000
Message-ID: <240498.rc1268548751@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266003805@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266003805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1268548751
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

Another thing adding to complexity: `pkgsTargetTarget` is an edge forward, but `stdenv` is an edge back, because `stdenv.cc`'s host platform is always `buildPlatform`. E.g. in `nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform`, `gcc`'s host is aarch64, but `stdenv.cc`'s host is x86_64.

1. Can't we actually drop both `stdenv` and `pkgsTargetTarget`? Isn't it the case with splicing, that if we put `cc.lib` into the correct `deps<host><target>` (`buildInputs`, in our case?), then we don't have to access `pkgs<host><target>` manually?
2. Either way, you can make the decision in the cross-compilation PR
3. Would it perhaps make sense to move the libstdc++ parameter into `cudaPackages` attributes and accept it as an .override-able argument like so: https://github.com/SomeoneSerge/nixpkgs/pull/5/files#diff-39a8f9c15e23296b8362fc5df0027cb4439e026a8c3793eaf6179353578ffb29R74-R76 . This can be convenient for debugging, e.g. you could do `nix build .#cudaPackages.gccForLibs.lib ; readelf -h result-lib/aarch64-unknown-linux-gnu/lib/libstdc++.so`, `nix build .#buildPackages.cudaPackages.gccForLibs.lib`, etc
