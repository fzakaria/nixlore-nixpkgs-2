From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Sat, 08 May 2021 07:18:37 +0000
Message-ID: <121655.rc628714589@nixpkgs.nixlore.dev>
In-Reply-To: <121655.rc625599929@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.rc625599929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r628714589
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -855,7 +855,13 @@ self: super: {
>    swagger2 = if (pkgs.stdenv.hostPlatform.isAarch32 || pkgs.stdenv.hostPlatform.isAarch64) then dontHaddock (dontCheck super.swagger2) else super.swagger2;
>  
>    # hledger-lib requires the latest version of pretty-simple
> -  hledger-lib = super.hledger-lib.override { pretty-simple = self.pretty-simple; };
> +  hledger-lib = appendPatch
> +    (super.hledger-lib.override { pretty-simple = self.pretty-simple; })

I see you also did it and it already got merged in master so I removed my commit.
