From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 1.7.3 -> 2.0.2
Date: Thu, 08 Sep 2022 19:35:09 +0000
Message-ID: <190144.rc966351561@nixpkgs.nixlore.dev>
In-Reply-To: <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
References: <190144@nixpkgs.nixlore.dev> <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190144#discussion_r966351561
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -739,7 +739,7 @@ self: super: builtins.intersectAttrs super {
>    }) super.haskell-language-server;
>  
>    # tests depend on a specific version of solc
> -  hevm = dontCheck (doJailbreak super.hevm);
> +  hevm = unmarkBroken (dontCheck (appendPatch ./patches/hevm-update-deps.patch super.hevm));

2. We almost never use `unmarkBroken`.  Instead, you'll need to remove `hevm` from the broken list in `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`.
3. We try to never carry around `.patch` files in Nixpkgs because it bloats the repo.  If at all possible, we like to pull commits or PRs from upstream with `fetchpatch`.  There should be a bunch of examples of that in this file and `pkgs/development/haskell-modules/configuration-common.nix`.
