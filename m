From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Thu, 10 Sep 2020 15:33:07 +0000
Message-ID: <97661.rc486438502@nixpkgs.nixlore.dev>
In-Reply-To: <97661.patch.80a6743c37e1@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.patch.80a6743c37e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r486438502
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade/default.nix b/pkgs/development/libraries/opencascade/default.nix
> @@ -1,6 +1,13 @@
>  { stdenv, fetchFromGitHub, fetchpatch, libGL, libGLU, libXmu, cmake, ninja,
> -  pkgconfig, fontconfig, freetype, expat, freeimage, vtk }:
> +  pkgconfig, fontconfig, freetype, expat, freeimage, vtk
>  
> +, withGl2ps ? false, gl2ps

My personal opinion is that we should avoid adding too much configuration, unless it is: a) used by other packages in nixpkgs b) built (means tested) on Hydra. In this case, it is seems to be perfectly reasonable to add the small `gl2ps` dependency unconditionally. The `tbb` is a bigger dependency, and without knowing much about opencascade I can't tell if some people would ever want a build without `tbb`. I believe, in nixpkgs we generally prefer to build against most comprehensive set of dependencies, so `tbb` should be included by default too. That way, the people who do want it, they would be able to get a build substituted from the binary cache.
