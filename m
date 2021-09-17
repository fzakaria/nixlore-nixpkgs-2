From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc901.haskell-language-server: Fix build
Date: Fri, 17 Sep 2021 14:21:42 +0000
Message-ID: <138271.rc711099709@nixpkgs.nixlore.dev>
In-Reply-To: <138271.patch.d71129e1af35@nixpkgs.nixlore.dev>
References: <138271@nixpkgs.nixlore.dev> <138271.patch.d71129e1af35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138271#discussion_r711099709
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -104,14 +104,69 @@ self: super: {
> [...]
> -    ghc-lib-parser-ex = self.ghc-lib-parser-ex_9_0_0_4;
> -  });
> +  hlint = super.hlint_3_3_4;
>  
>    # pick right version for compiler
>    ghc-api-compat = doDistribute super.ghc-api-compat_9_0_1;
> +  ghc-lib-parser = overrideCabal self.ghc-lib-parser_9_0_1_20210324 {
> +    doHaddock = false;

Is there an issue  / context for this?
