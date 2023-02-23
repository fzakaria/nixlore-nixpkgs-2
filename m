From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 04:48:23 +0000
Message-ID: <217367.rc1115232361@nixpkgs.nixlore.dev>
In-Reply-To: <217367.patch.dddc103fdbf1@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev> <217367.patch.dddc103fdbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1115232361
X-GitHub-Login: samuela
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

Why json instead of nix?
