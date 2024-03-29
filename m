From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 13:34:15 +0000
Message-ID: <243619.rc1544505822@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1544505822
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -164,18 +165,33 @@
> [...]
> +
> +, # Whether to build an unregisterised version of GHC.
> +  # GHC will normally auto-detect whether it can do a registered build, but this
> +  # option will force it to do an unregistered build when set to true.
> +  # See https://gitlab.haskell.org/ghc/ghc/-/wikis/building/unregisterised
> +  # Registerised RV64 compiler produces programs that segfault
> +  # See https://gitlab.haskell.org/ghc/ghc/-/issues/23957
> +  enableUnregisterised ? stdenv.hostPlatform.isRiscV64 || stdenv.targetPlatform.isRiscV64

Registerised riscv64 builds of ghc >=9.6 work for me natively (build = host = target) and this is the default behaviour before this PR. Can you preserve that for all hadrian-based builds?
