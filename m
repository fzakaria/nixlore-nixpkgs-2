From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsodium: feed c2hs dependency
Date: Tue, 25 Aug 2020 11:13:37 +0000
Message-ID: <96266.rc476367713@nixpkgs.nixlore.dev>
In-Reply-To: <96266.rc476357231@nixpkgs.nixlore.dev>
References: <96266@nixpkgs.nixlore.dev> <96266.rc476357231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96266#discussion_r476367713
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -158089,14 +158089,15 @@ self: {
>  
>    "libsodium" = callPackage
>      ({ mkDerivation, base, hedgehog, libsodium, tasty, tasty-hedgehog
> -     , tasty-hunit
> +     , tasty-hunit, c2hs

Fixed it with a cabal override in `configuration-common.nix`

The reason we need to do this is because the author neglected to include c2hs in build-tool-depends in the package uploaded to hackage. It's fixed in their repo, but no release to hackage yet.

I've now written this in a style, that this only overrides libraryToolDepends if it's not specified already.
