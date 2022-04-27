From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Wed, 27 Apr 2022 09:02:39 +0000
Message-ID: <169623.rc859558079@nixpkgs.nixlore.dev>
In-Reply-To: <169623.rc859250194@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev> <169623.rc859250194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#discussion_r859558079
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -1,10 +1,14 @@
> [...]
> +  cudaSupport ? false, cudaPackages }:
>  
> -assert !cudaSupport || cudatoolkit != null;
> +assert cudaSupport -> cudaPackages != { };
>  
> -let boost_static = boost17x.override { enableStatic = true; };
> +let
> +  boost_static = boost17x.override { enableStatic = true; };

Right, I guess "by default" is plain incorrect wording. There is "a perspective", from which static builds are still "preferable": you get _fewer_ derivations in the runtime closure, might even get binaries that you can patchelf and ship to a non-nixos system, might even get a smaller runtime closure in some corner cases, when the expression shipping shared libraries also propagates irrelevant. For example, our `symlinkJoin`-ed cuda is a runtime dependency that ships shared libraries, but also nvcc and static archives: nix does not have means to know it won't need them at runtime. If all of cuda was linked statically, that wouldn't happen
