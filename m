From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Fri, 14 Jul 2023 14:09:04 +0000
Message-ID: <240387.rc1263782423@nixpkgs.nixlore.dev>
In-Reply-To: <240387.patch.5407503fba4b@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev> <240387.patch.5407503fba4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#discussion_r1263782423
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -60,22 +66,20 @@ self: super: {
> [...]
> +    self.data-array-byte
> +    self.base-orphans
> +  ] super.hashable;
> +
>    hashable-time = doJailbreak super.hashable-time;
>    HTTP = overrideCabal (drv: { postPatch = "sed -i -e 's,! Socket,!Socket,' Network/TCP.hs"; }) (doJailbreak super.HTTP);
>    integer-logarithms = overrideCabal (drv: { postPatch = "sed -i -e 's,integer-gmp <1.1,integer-gmp < 2,' integer-logarithms.cabal"; }) (doJailbreak super.integer-logarithms);
>    lukko = doJailbreak super.lukko;

v0.1.1.3 from stackage.yaml even allows GHC 9.6 in [revision 4](https://hackage.haskell.org/package/lukko-0.1.1.3/revisions/). So this shouldn't be needed.
