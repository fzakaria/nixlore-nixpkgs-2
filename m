From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Thu, 23 Feb 2023 20:52:55 +0000
Message-ID: <217367.rc1116236759@nixpkgs.nixlore.dev>
In-Reply-To: <217367.rc1115232361@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev> <217367.rc1115232361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1116236759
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

Yeah, Nix (the language) is also a config/data format like JSON, although it's easy to lose sight of it. There are a few JSON files in nixpkgs (eg cudaPackages) but this is almost always because they are downloaded from some upstream source. In this case this file is being written by hand, so let's stick with Nix.

> Would you prefer a standalone file or for it to be in the same file? My concern with it being in the same file is that it may get very long.

Agreed, let's keep it to a separate file!
