From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 20:30:52 +0000
Message-ID: <218035.rc1131558199@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131558199
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -34,24 +52,29 @@ in buildPythonPackage rec {
> [...]
> +  # NOTE: We essentially override the compilers provided by stdenv because we don't have a hook
> +  #   for cudaPackages to swap in compilers supported by NVCC.
> +  preConfigure = lib.optionalString cudaSupport ''
> +    export CC=${cudatoolkit.cc}/bin/cc
> +    export CXX=${cudatoolkit.cc}/bin/c++
> +    export CUDAHOSTCXX=${cudatoolkit.cc}/bin/c++
> +    export TORCHVISION_INCLUDE="${libjpeg_turbo.dev}/include/"
> +    export TORCHVISION_LIBRARY="${libjpeg_turbo}/lib/"

are these variables only necessary when `cudaSupport = true`? this looks to change them to only being set when `cudaSupport = true`
