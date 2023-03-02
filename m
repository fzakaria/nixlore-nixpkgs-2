From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 16:43:07 +0000
Message-ID: <218265.rc1123407587@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119467887@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119467887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123407587
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -102,38 +88,79 @@ let
> [...]
> -  # A list of CUDA gencode arguments to pass to NVCC.
> -  cudaGencode =
> -    let
> -      base = gencodeMapper "sm" cudaComputeCapabilities;
> -      forwardCompat = gencodeMapper "compute" [ (lists.last cudaComputeCapabilities) ];
> -    in
> -    base ++ lists.optionals (config.cudaForwardCompat or true) forwardCompat;
> +  formatCapabilities = { cudaCapabilities, enableForwardCompat ? true }: rec {

I'm OK with `cudaFlags`, because we often `inherit (cudaPackages) cudaFlags` and use it as `cudaFlags` ever since
