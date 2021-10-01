From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc921: use random_1_2_1 (and related fixes)
Date: Fri, 01 Oct 2021 12:26:28 +0000
Message-ID: <140144.rc720202362@nixpkgs.nixlore.dev>
In-Reply-To: <140144.patch.d13d16cffb4c@nixpkgs.nixlore.dev>
References: <140144@nixpkgs.nixlore.dev> <140144.patch.d13d16cffb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140144#discussion_r720202362
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -63,6 +63,7 @@ self: super: {
>    HTTP = overrideCabal (doJailbreak super.HTTP) (drv: { postPatch = "sed -i -e 's,! Socket,!Socket,' Network/TCP.hs"; });
>    integer-logarithms = overrideCabal (doJailbreak super.integer-logarithms) (drv: { postPatch = "sed -i -e 's,integer-gmp <1.1,integer-gmp < 2,' integer-logarithms.cabal"; });
>    lukko = doJailbreak super.lukko;
> +  network = doJailbreak super.network;

Wouldn't using `network_3_1_2_2` work as well?
