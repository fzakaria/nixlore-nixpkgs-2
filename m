From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: unbreak on aarch64-darwin
Date: Wed, 20 Jul 2022 22:55:28 +0000
Message-ID: <182057.rc926116134@nixpkgs.nixlore.dev>
In-Reply-To: <182057.patch.e9c1d81bf340@nixpkgs.nixlore.dev>
References: <182057@nixpkgs.nixlore.dev> <182057.patch.e9c1d81bf340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182057#discussion_r926116134
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
> @@ -49,6 +49,26 @@ stdenv.mkDerivation rec {
> [...]
> +  #             ldr     x0, [x0, ___stack_chk_guard];momd
> +  #                              ^
> +  #     /private/tmp/nix-build-arpack-3.8.0.drv-0/ccuy4kLL.s:46:15: error: index must be an integer in range [-256, 255].
> +  #             ldr     x0, [x0, ___stack_chk_guard];momd
> +  #                              ^
> +  #     make[1]: *** [CMakeFiles/cmTC_2526c.dir/build.make:78: CMakeFiles/cmTC_2526c.dir/testFortranCompiler.f.o] Error 1
> +  #     make[1]: Leaving directory '/private/tmp/nix-build-arpack-3.8.0.drv-0/source/build/CMakeFiles/CMakeTmp'
> +  #     make: *** [Makefile:127: cmTC_2526c/fast] Error 2

Again, we can't put the output of every build failure we fix into the comments otherwise nixpkgs would be ten times the size it is.
