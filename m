From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 16:40:18 +0000
Message-ID: <218265.rc1123403009@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119467887@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119467887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123403009
X-GitHub-Login: ConnorBaker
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

You're right, there's a lot of repetition! I just saw that inside `cudaPackages` things generally had a `cuda` prefix and made sure to do that for everything inside `cudaFlags`. I'm down to change to something else if you think it'd be more helpful -- `cudaPackages.flags.capabilities` is certainly less a mouthful.
