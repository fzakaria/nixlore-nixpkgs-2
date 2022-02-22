From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Feb 2022 12:44:40 +0000
Message-ID: <160733.rc811906312@nixpkgs.nixlore.dev>
In-Reply-To: <160733.patch.fce0a0eb1b14@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.patch.fce0a0eb1b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r811906312
X-GitHub-Login: turboMaCk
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

I think we should consider keeping old `attoparsec` version as `attoparsec_0_13` here. At least `elmPackages.elm` needs this version (via snap-core) but there might be more packages like that. Either we can keep it in haskellPackages set or we can do the override in elmPackages
