From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Mon, 25 Oct 2021 13:55:02 +0000
Message-ID: <138407.rc735624821@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717562208@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717562208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r735624821
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -37,23 +37,4 @@ self: super: {
> [...]
> -  # cabal2nix cabal://ap-normalize-0.1.0.1
> -  ap-normalize = self.callPackage ../misc/haskell/ap-normalize {};
> -  # cabal2nix cabal://distribution-nixpkgs
> -  distribution-nixpkgs_1_6_0 = self.callPackage ../misc/haskell/distribution-nixpkgs.nix {};
> -  # cabal2nix cabal://cabal2nix-2.18.0
> -  cabal2nix = self.callPackage ../misc/haskell/cabal2nix.nix {
> -    distribution-nixpkgs = self.distribution-nixpkgs_1_6_0;
> -  };

These were added to overwrite *existing* attributes with newer versions. The same is now achieved by changing the version constraints in `frozen.yaml`.
