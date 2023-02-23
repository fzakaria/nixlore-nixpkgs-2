From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 21:35:19 +0000
Message-ID: <217367.rc1116270285@nixpkgs.nixlore.dev>
In-Reply-To: <217367.rc1115232361@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev> <217367.rc1115232361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1116270285
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -13,66 +24,120 @@ let
> [...]
> -  cudaCapabilities = cudaRealCapabilities ++ lib.optional (config.cudaForwardCompat or true) capabilitiesForward;
> -  cudaGencode = gencodeMapper "sm" cudaRealCapabilities ++ lib.optionals (config.cudaForwardCompat or true) (gencodeMapper "compute" [ (lib.last cudaPTXArchs) ]);
> -
> -  cudaCapabilitiesCommaString = lib.strings.concatStringsSep "," cudaCapabilities;
> -  cudaCapabilitiesSemiColonString = lib.strings.concatStringsSep ";" cudaCapabilities;
> -  cudaRealCapabilitiesCommaString = lib.strings.concatStringsSep "," cudaRealCapabilities;
> +  # gpus :: List Gpu
> +  gpus = trivial.importJSON ./gpus.json;

Done in new commit
