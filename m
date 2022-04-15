From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 15 Apr 2022 03:49:44 +0000
Message-ID: <168745.rc851039880@nixpkgs.nixlore.dev>
In-Reply-To: <168745.rc851033778@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.rc851033778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r851039880
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -156,7 +175,7 @@ in buildPythonPackage rec {
>  
>    preConfigure = lib.optionalString cudaSupport ''
>      export TORCH_CUDA_ARCH_LIST="${lib.strings.concatStringsSep ";" final_cudaArchList}"
> -    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
> +    export CC=${cc}/bin/gcc CXX=${cc}/bin/g++

Yeah, we need to move the "compatible GCCs` list into the redist expression instead, otherwise it looks kind of weird
