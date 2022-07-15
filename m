From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Fri, 15 Jul 2022 22:07:18 +0000
Message-ID: <181242.rc922544756@nixpkgs.nixlore.dev>
In-Reply-To: <181242.rc919191475@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.rc919191475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r922544756
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -139,4 +139,10 @@ self: super: {
>    # Not possible to build in the main GHC 9.0 package set
>    # https://github.com/awakesecurity/spectacle/issues/49
>    spectacle = doDistribute (markUnbroken super.spectacle);
> +
> +  # fails on missing doccheck dependency on ghc < 9.0
> +  autodocodec = dontCheck super.autodocodec;

It'll be updated automatically by the next haskell-updates rotation, you don't need to do anything. I think someone will start one in the next few days, we're just all a little busy atm.
