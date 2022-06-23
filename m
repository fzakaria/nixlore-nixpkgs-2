From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 12:10:18 +0000
Message-ID: <178397.rc904940833@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904422754@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904422754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904940833
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/generic.nix b/pkgs/development/libraries/science/math/tensorrt/generic.nix
> @@ -25,16 +26,14 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = [
>      cudatoolkit.cc.cc.lib # libstdc++
> -  ];
> -
> -  propagatedBuildInputs = [
>      cudatoolkit
> -    cudaPackages.cudnn
> +    cudnn

@samuela yeah, `cudnn` is exposed in nixpkgs as `cudaPackages.cudnn`, and `tensorrt` as `cudaPackages.tensorrt`; the current expression is called from an extension to `cudaPackages`

I think the actual confusing part is that we have pieces of `cudaPackages` spread out all over the place in paths like `pkgs/development/libraries/science/math/` rather than kept together, but this matter is out of scope now
