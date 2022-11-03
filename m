From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.swarm: fix broken package
Date: Thu, 03 Nov 2022 16:35:30 +0000
Message-ID: <199356.rc1013148878@nixpkgs.nixlore.dev>
In-Reply-To: <199356.rc1013016624@nixpkgs.nixlore.dev>
References: <199356@nixpkgs.nixlore.dev> <199356.rc1013016624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199356#discussion_r1013148878
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2635,4 +2635,12 @@ in {
>  
>    # 2022-10-04: Needs newer tasty-dejafu than (currently) in stackage
>    rec-def = super.rec-def.override { tasty-dejafu = self.tasty-dejafu_2_1_0_0; };
> +
> +  # 2022-11-03: Builds with brick 1.0 which in turn works with text-zipper 0.12
> +  # Other dependencies are resolved with doJailbreak for both swarm and brick_1_0
> +  swarm = doJailbreak (super.swarm.override {

I am unable to locate brick_1_3 in hackage-packages.nix :(
