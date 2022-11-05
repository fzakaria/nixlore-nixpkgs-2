From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] haskellPackages: update stackage and hackage
Date: Sat, 05 Nov 2022 01:55:05 +0000
Message-ID: <199424.rc1014546713@nixpkgs.nixlore.dev>
In-Reply-To: <199424.patch.c171316c9373@nixpkgs.nixlore.dev>
References: <199424@nixpkgs.nixlore.dev> <199424.patch.c171316c9373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199424#discussion_r1014546713
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2643,6 +2643,9 @@ in {
>    # 2022-10-04: Needs newer tasty-dejafu than (currently) in stackage
>    rec-def = super.rec-def.override { tasty-dejafu = self.tasty-dejafu_2_1_0_0; };
>  
> +  # 2022-11-05: https://github.com/ysangkok/haskell-tzdata/issues/3
> +  tzdata = dontCheck super.tzdata;

Should be fixed as soon as https://github.com/NixOS/nixpkgs/pull/198475 propagates to our branch. Possibly should have an `assert pkgs.tzdata.version == "2022e"; … ` in front.
