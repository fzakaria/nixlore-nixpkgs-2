From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GHC / Haskell packages, wasm cross compilation support
Date: Mon, 06 Jul 2020 06:21:31 +0000
Message-ID: <92168.rc450005497@nixpkgs.nixlore.dev>
In-Reply-To: <92168.rc449779988@nixpkgs.nixlore.dev>
References: <92168@nixpkgs.nixlore.dev> <92168.rc449779988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92168#discussion_r450005497
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -207,7 +207,7 @@ let
>      (enableFeature enableExecutableProfiling (if versionOlder ghc.version "8" then "executable-profiling" else "profiling"))
>      (enableFeature enableSharedLibraries "shared")
>      (optionalString (versionAtLeast ghc.version "7.10") (enableFeature doCoverage "coverage"))
> -    (optionalString (versionOlder "8.4" ghc.version) (enableFeature enableStaticLibraries "static"))
> +    (optionalString (versionOlder "8.4" ghc.version && !stdenv.hostPlatform.isWasm) (enableFeature enableStaticLibraries "static"))

Fixed this.
