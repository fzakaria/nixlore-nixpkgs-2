From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Feb 2022 12:46:25 +0000
Message-ID: <160733.rc811907898@nixpkgs.nixlore.dev>
In-Reply-To: <160733.rc811906312@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.rc811906312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r811907898
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -35575,36 +35374,6 @@ self: {
> [...]
> -         directory filepath ghc-prim http-types parsec scientific text
> -         transformers unordered-containers vector
> -       ];
> -       description = "Fast combinator parsing for bytestrings and text";
> -       license = lib.licenses.bsd3;
> -     }) {};
> -
> -  "attoparsec_0_14_4" = callPackage

Yes, this is easily done by adding an `attoparsec == 0.13.*` entry in `configuration-hackage2nix/main.yaml`'s `extra-packages` section and running `maintainers/script/haskell/regenerate-hackage-packages.sh`.

I'd not downgrade to 0.13 by default in `haskell.packages.ghc8107`, but doing so in the elm specific overlays should be easy.
