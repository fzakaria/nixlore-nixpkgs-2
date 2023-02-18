From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.*.cabal-install*: unify overrides, haskellPackages.guardian: fix build
Date: Sat, 18 Feb 2023 20:30:58 +0000
Message-ID: <216997.rc1111107746@nixpkgs.nixlore.dev>
In-Reply-To: <216997.rc1111105958@nixpkgs.nixlore.dev>
References: <216997@nixpkgs.nixlore.dev> <216997.rc1111105958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216997#discussion_r1111107746
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1053,10 +1053,12 @@ self: super: builtins.intersectAttrs super {
> [...]
> -  Cabal_3_8_1_0 = doDistribute (super.Cabal_3_8_1_0.override {
> +  Cabal_3_8_1_0 = doDistribute (super.Cabal_3_8_1_0.override ({
>      Cabal-syntax = self.Cabal-syntax_3_8_1_0;
> +  } // lib.optionalAttrs (lib.versionOlder self.ghc.version "9.2.5") {
> +    # Use process core package when possible
>      process = self.process_1_6_16_0;
> -  });
> +  }));

No particular reason, just was there before. I guess these kinds of overrides are a gray area.
