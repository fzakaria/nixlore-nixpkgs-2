From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 12:15:31 +0000
Message-ID: <217367.rc1115587938@nixpkgs.nixlore.dev>
In-Reply-To: <217367.rc1115232361@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev> <217367.rc1115232361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1115587938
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

I think of JSON as a format for storing data more than I do nix, but there's no reason it can't be a nix file.

Would you prefer a standalone file or for it to be in the same file? My concern with it being in the same file is that it may get very long.
