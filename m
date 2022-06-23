From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 00:41:43 +0000
Message-ID: <178397.rc904423059@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904423059
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -33,20 +33,15 @@ buildPythonPackage rec {
> [...]
> -  runtimeDependencies = [
> -    cudaPackages.tensorrt
> -  ];
> -
> -  propagatedBuildInputs = [
> -    cudatoolkit
> +  buildInputs = [
> +    cudaPackages.cudatoolkit

Can we use the new individual cudaPackages instead? We're trying to move away from `cudaPackages.cudatoolkit` as much as possible.
