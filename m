From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Thu, 14 Jul 2022 13:58:11 +0000
Message-ID: <181242.rc921187941@nixpkgs.nixlore.dev>
In-Reply-To: <181242.rc919191475@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.rc919191475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r921187941
X-GitHub-Login: DavHau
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

This exact autodocodec version (0.1.0.2) builds and tests fine using `stack test`. The error is likely because of some dependency mismatch introduced by nixpkgs. The application cabal2json which I'm actually interested in, works fine.

I do not have the power to release a new autodocodec. Would it be acceptable to mark autodocodec as broken, and make an override just for cabal2json that unbreaks it?
