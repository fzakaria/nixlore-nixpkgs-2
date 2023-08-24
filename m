From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 24 Aug 2023 13:53:41 +0000
Message-ID: <240498.rc1304371656@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304371656
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,65 @@ for your specific card(s).
> [...]
> +
> +## Adding a new CUDA release {#adding-a-new-cuda-release}
> +
> +> **WARNING**
> +>
> +> This section of the docs is still very much in progress. Feedback is welcome in GitHub Issues tagging @NixOS/cuda-maintainers or on [Matrix](https://matrix.to/#/#cuda:nixos.org).
> +
> +The CUDA Toolkit is a suite of CUDA libraries and software meant to provide a development environment for CUDA-accelerated applications. Until the release of CUDA 11.4, NVIDIA had only made the CUDA Toolkit available as a multi-gigabyte runfile installer, which we provide through `cudaPackages.cudatoolkit`. From CUDA 11.4 and onwards, NVIDIA has also provided CUDA redistributables (“CUDA-redist”): individually packaged CUDA Toolkit components meant to facilitate redistribution and inclusion in downstream projects. These packages are available in the `cudaPackages` package set.

What do you think about re-iterating what these paths like `cudaPackages` are?
```diff
- which we provide through `cudaPackages.cudatoolkit`
+ which we provide through the `cudaPackages.cudatoolkit` attribute
```
or (I don't like this though)
```diff
- which we provide through `cudaPackages.cudatoolkit`
+ which we provide through the `cudaPackages.cudatoolkit` attribute (e.g. `nix-build '<nixpkgs>' -A cudaPackages.cudatoolkit`)
```
