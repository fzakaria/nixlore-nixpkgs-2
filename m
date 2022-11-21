From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fixes
Date: Mon, 21 Nov 2022 14:39:45 +0000
Message-ID: <202050.rc1028124460@nixpkgs.nixlore.dev>
In-Reply-To: <202050.rc1028117724@nixpkgs.nixlore.dev>
References: <202050@nixpkgs.nixlore.dev> <202050.rc1028117724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202050#discussion_r1028124460
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1840,9 +1813,9 @@ self: super: {
>    # https://github.com/jaspervdj/profiteur/issues/33
>    profiteur = doJailbreak super.profiteur;
>  
> -  # Test suite has overly strict bounds on tasty.
> +  # Test suite has overly strict bounds on tasty, jailbreaking fails.
>    # https://github.com/input-output-hk/nothunks/issues/9
> -  nothunks = doJailbreak super.nothunks;
> +  nothunks = dontCheck super.nothunks;

Not sure, how jailbreaking fails, but if it is because of cabal flags then we patch (or regex).
Disabling checks is also okay, I guess.
