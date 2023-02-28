From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 00:59:58 +0000
Message-ID: <218265.rc1119467887@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119467887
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

@ConnorBaker I needed the names of "currently enabled" cuda platforms (now exposed in` archNames`), so I sort of moved things around a little and ended up cutting names after I noticed myself writing things like `cudaCapabilities ? cudaPackages.cudaFlags.cudaArchNames` (something too many cucucucudas). I think we might want to go even more radical (e.g. why `cudaFlags.cudaCapabilities` and not `cudaFlags.capabilities`). Open to any suggestions and recommendations here
