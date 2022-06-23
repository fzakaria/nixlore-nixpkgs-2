From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 04:59:00 +0000
Message-ID: <178397.rc904519815@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904423059@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904423059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904519815
X-GitHub-Login: aidalgol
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

Looks as if we don't even need anything from `cudatoolkit` in this package.  I removed it and rebuilt the package to see what `autoPatchelf` failed to find, and it built just find, and I'm not getting a different error when I try to use the `tensorrt` python module.
