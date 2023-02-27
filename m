From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Mon, 27 Feb 2023 15:35:03 +0000
Message-ID: <218265.rc1118914379@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1118914379
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -51,28 +51,33 @@ let
> [...]
> -  cudaRealArchs = archMapper "sm" cudaRealCapabilities;
> -  cudaPTXArchs = archMapper "compute" cudaRealCapabilities;
> -  cudaArchs = cudaRealArchs ++ [ (lib.last cudaPTXArchs) ];
>  
> -  cudaArchNames = lib.unique (map (v: cudaMicroarchitectureNames.${lib.versions.major v}) cudaRealCapabilities);
> -  cudaCapabilities = cudaRealCapabilities ++ lib.optional (config.cudaForwardCompat or true) capabilitiesForward;
> -  cudaGencode = gencodeMapper "sm" cudaRealCapabilities ++ lib.optionals (config.cudaForwardCompat or true) (gencodeMapper "compute" [ (lib.last cudaPTXArchs) ]);
> +  formatCapabilities = cudaRealCapabilities: rec {

Oh, I forgot about https://github.com/NixOS/nixpkgs/pull/217367
