From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 19:43:29 +0000
Message-ID: <243619.rc1289117142@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288306771@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288306771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1289117142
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

In my testing, I found that a registerised stage 1 cross-compiler outputs programs that segfault, meaning that both stage 1 (outputs broken programs) and stage 2 (is itself broken) are unusable. I don't see the need to check `hostPlatform`, since `targetPlatform` is `RiscV64` whether we want stage 1 or 2.

There isn't an upstream issue yet, but I've been meaning to create one. I'm currently doing a native build of 9.2.8 to verify that it isn't already fixed in 9.6.2 (the only version I've tested on native so far). I'll add a link to it in the code once I create it.
