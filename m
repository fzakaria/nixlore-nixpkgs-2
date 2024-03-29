From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 09:20:23 +0000
Message-ID: <243619.rc1544277723@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288306771@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288306771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1544277723
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4.nix b/pkgs/development/compilers/ghc/9.2.4.nix
> @@ -61,6 +61,13 @@
> [...]
>    disableLargeAddressSpace ? stdenv.targetPlatform.isiOS
> +
> +, # Whether to build an unregisterised version of GHC.
> +  # GHC will normally auto-detect whether it can do a registered build, but this
> +  # option will force it to do an unregistered build when set to true.
> +  # See https://gitlab.haskell.org/ghc/ghc/-/wikis/building/unregisterised
> +  # Registerised RV64 cross-compiler currently produces programs that segfault
> +  enableUnregisterised ? !stdenv.buildPlatform.isRiscV64 && stdenv.targetPlatform.isRiscV64

I've since discovered that native RISC-V compilers also segfault, so I'll change this to `stdenv.hostPlatform.isRiscV64 || stdenv.targetPlatform.isRiscV64` (`hostPlatform` to ensure stage 2 GHC doesn't crash, `targetPlatform` to ensure compiled Haskell programs don't crash).
