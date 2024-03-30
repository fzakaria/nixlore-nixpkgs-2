From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sat, 30 Mar 2024 09:42:44 +0000
Message-ID: <243619.rc1545262090@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1544505822@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1544505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1545262090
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

> Is that true even when building more complex programs like Pandoc?
> 
> From my testing with 9.6.2, registerised initially appeared to work until I tried compiling something more complex.

Yes I got pandoc and shellcheck installed and tested basic functionality. Only cachix failed to compile with "error: cycle detected in build of '/nix/store/[..]-cachix-1.7.drv' in the references of output 'bin' from output 'out'" which I have yet to look into. I will try to rebuild a new registerised 9.6.4 from your branch and will report back.
