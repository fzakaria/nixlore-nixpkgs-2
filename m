From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 23:11:02 +0000
Message-ID: <218035.rc1131729890@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131729890
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -33,25 +53,30 @@ in buildPythonPackage rec {
> [...]
> +    export TORCHVISION_LIBRARY="${libjpeg_turbo}/lib/"
> +  ''
> +  # NOTE: We essentially override the compilers provided by stdenv because we don't have a hook
> +  #   for cudaPackages to swap in compilers supported by NVCC.
> +  + lib.optionalString cudaSupport ''
> +    export CC=${cudatoolkit.cc}/bin/cc
> +    export CXX=${cudatoolkit.cc}/bin/c++
> +    export CUDAHOSTCXX=${cudatoolkit.cc}/bin/c++

Ugh, forgot we don't need to set `CUDAHOSTCXX` anymore: https://github.com/NixOS/nixpkgs/blob/a59944f1c11a5e1a6bd33cad379dae257d4bf40b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L50
