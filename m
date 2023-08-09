From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 10:36:55 +0000
Message-ID: <243619.rc1288288397@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1288288397
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -132,6 +132,7 @@ let
>      pkgsBuildTarget.targetPackages.stdenv.cc
>    ] ++ lib.optional useLLVM buildTargetLlvmPackages.llvm;
>  
> +  buildCC = pkgsBuildHost.stdenv.cc;

Use `buildPackages.stdenv.cc` here, not because it makes an actual difference, but because it makes everything a bit clearer, since it is the [convention](https://nixos.org/manual/nixpkgs/stable/#cross-qa-build-c-program-in-build-environment).

Alternatively, for consistency with the others, `pkgsBuildBuild.targetPackages.stdenv.cc`.
