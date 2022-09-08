From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 1.7.3 -> 2.0.2
Date: Thu, 08 Sep 2022 20:03:57 +0000
Message-ID: <190144.rc966373409@nixpkgs.nixlore.dev>
In-Reply-To: <190144.rc966351561@nixpkgs.nixlore.dev>
References: <190144@nixpkgs.nixlore.dev> <190144.rc966351561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190144#discussion_r966373409
X-GitHub-Login: arcz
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

Fixed 2.
