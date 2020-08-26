From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.autoapply: fix build
Date: Wed, 26 Aug 2020 11:11:45 +0000
Message-ID: <96355.rc477220358@nixpkgs.nixlore.dev>
In-Reply-To: <96355.rc477213262@nixpkgs.nixlore.dev>
References: <96355@nixpkgs.nixlore.dev> <96355.rc477213262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96355#discussion_r477220358
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1444,6 +1444,12 @@ self: super: {
>    # So let's not go there any just disable the tests altogether.
>    hspec-core = dontCheck super.hspec-core;
>  
> +  # Missing a file required for tests in 0.4, fixed in 0.4.1
> +  # Also use correct dependency

Thanks, 

It'll still need to use th-desugar-1.11. I'll close this PR and open a new one with just that change targeting the haskell-updates branch when nixpkgs is using 0.4.1
