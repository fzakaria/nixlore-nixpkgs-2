From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptohash-sha512: fix by jailbreaking
Date: Tue, 08 Dec 2020 12:06:46 +0000
Message-ID: <106333.rc538292892@nixpkgs.nixlore.dev>
In-Reply-To: <106333.patch.e6e2ce67bd43@nixpkgs.nixlore.dev>
References: <106333@nixpkgs.nixlore.dev> <106333.patch.e6e2ce67bd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106333#discussion_r538292892
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -821,6 +818,10 @@ self: super: {
>    # Needs QuickCheck <2.10, HUnit <1.6 and base <4.10
>    pointfree = doJailbreak super.pointfree;
> 
> +  # Test suite build depends on ancient tasty 0.11.x.
> +  # Depends on ancient base <4.12
> +  cryptohash-sha512 = doJailbreak super.cryptohash-sha512;

@layus A couple things here:

1. Can you rebase this on `haskell-updates` (and change base branch here as well)?  We generally send all Haskell PRs to the `haskell-updates` branch (since hackage-packages.nix gets regenerated automatically on that branch).
2. Can you remove `cryptohash-sha512` from the list of broken packages in `configuration-hackage2nix.yaml` (instead of editing hackage-packages.nix directly)?  `hackage-packages.nix` gets updated everyday automatically.
3. Can you link to the upstream issue about fixing the tasty and base version constraints here in the code?  This is so that the haskell-ecosystem maintainers in nixpkgs know when `doJailbreak` can be removed.
