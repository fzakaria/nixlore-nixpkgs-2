From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: support cross compilation
Date: Mon, 18 Sep 2023 00:50:05 +0000
Message-ID: <249147.rc1328179161@nixpkgs.nixlore.dev>
In-Reply-To: <249147.patch.62941d939b66@nixpkgs.nixlore.dev>
References: <249147@nixpkgs.nixlore.dev> <249147.patch.62941d939b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249147#discussion_r1328179161
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -86,7 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
>        };
>        inherit (unwrappedCC) lib;
>        nativeBuildInputs = [ makeWrapper ];
> -      buildCommand = ''
> +      buildCommand = let
> +        # Clang does not yet have targetConfig in passthru.
> +        targetPrefix = if stdenv.cc.isGNU then (lib.optionalString (unwrappedCC.targetConfig != null) "${unwrappedCC.targetConfig}-") else stdenv.cc.targetPrefix;

Unwrapped clang does not have prefixes
`pkgsCross.aarch64-multiplatform.clangStdenv.cc.cc` 

clang uses argv0 to pick the target
