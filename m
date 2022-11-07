From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hledger_1_27_1: Fix dependency toward hledger-lib
Date: Mon, 07 Nov 2022 17:17:16 +0000
Message-ID: <200055.rc1015696335@nixpkgs.nixlore.dev>
In-Reply-To: <200055.patch.28bb6ba05a2a@nixpkgs.nixlore.dev>
References: <200055@nixpkgs.nixlore.dev> <200055.patch.28bb6ba05a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200055#discussion_r1015696335
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1577,6 +1577,10 @@ self: super: {
>      ghc-paths = lsuper.ghc-paths.override { Cabal = null; };
>    });
>  
> +  hledger_1_27_1 = super.hledger_1_27_1.overrideScope  (lself: lsuper: {

Can you wrap this in a `doDistribute` call, so it is built by Hydra? Additionally, I'm fairly sure a plain `.override` would be enough which would be preferrable.
