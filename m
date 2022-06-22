From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 18:20:01 +0000
Message-ID: <178397.rc904098393@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.c8fba8254a5f@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.c8fba8254a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904098393
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/generic.nix b/pkgs/development/libraries/science/math/tensorrt/generic.nix
> @@ -0,0 +1,66 @@
> +{ lib
> +, stdenv
> +, callPackage
> +, cudatoolkit
> +, cudaPackages

```diff
- , cudaPackages
```

We have a convention that expressions inside `cudaPackages` scope ask directly for individual `cudaPackages` elements (like `cudatoolki`, `cuda_nvcc`, etc). In contrast, external expressions only ask for the entirety of `cudaPackages`
