From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Thu, 09 Mar 2023 22:33:13 +0000
Message-ID: <220366.rc1131693416@nixpkgs.nixlore.dev>
In-Reply-To: <220366.patch.dcbb5ed9026f@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev> <220366.patch.dcbb5ed9026f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#discussion_r1131693416
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -148,13 +157,6 @@ stdenv.mkDerivation {
> [...]
>  
> -  # NOTE: The stdenv's CXX is used when compiling the CMake test to determine the version of
> -  #   CUDA available. This isn't necessarily the same as cudatoolkit.cc, so we must set
> -  #   CUDAHOSTCXX.
> -  preConfigure = strings.optionalString cudaSupport ''
> -    export CUDAHOSTCXX=${cudatoolkit.cc}/bin/c++
> -  '';
> -

Removed because it's now set in `cuda_nvcc`: https://github.com/NixOS/nixpkgs/blob/a59944f1c11a5e1a6bd33cad379dae257d4bf40b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L52 and https://github.com/NixOS/nixpkgs/blob/a59944f1c11a5e1a6bd33cad379dae257d4bf40b/pkgs/development/compilers/cudatoolkit/common.nix#L163
