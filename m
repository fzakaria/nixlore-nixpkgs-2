From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 17 Aug 2023 03:58:55 +0000
Message-ID: <243619.rc1296649141@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288290346@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1296649141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -278,6 +282,9 @@ stdenv.mkDerivation (rec {
>      # LLVM backend on Darwin needs clang: https://downloads.haskell.org/~ghc/latest/docs/html/users_guide/codegens.html#llvm-code-generator-fllvm
>      export CLANG="${buildTargetLlvmPackages.clang}/bin/${buildTargetLlvmPackages.clang.targetPrefix}clang"
>    '' + ''
> +    export CC_STAGE0="${buildCC}/bin/${buildCC.targetPrefix}cc"
> +    export LD_STAGE0="${buildCC.bintools}/bin/${buildCC.bintools.targetPrefix}ld${lib.optionalString useLdGold ".gold"}"

I can't believe that "use gold" isn't an option we can pass to the bintools-wrapper.  It seems like that would be the right place for this kind of setting rather than repeating it in every package.  But this is a criticism of bintools-wrapper, not a criticism of ghc or this PR.
