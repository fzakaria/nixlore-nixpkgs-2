From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 14 Aug 2020 22:42:47 +0000
Message-ID: <95369.rc470894199@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r470894199
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hasura/default.nix b/pkgs/servers/hasura/default.nix
> @@ -25,30 +24,8 @@ let
> [...]
> -      immortal = self.callPackage ./immortal.nix { };
> -      # cabal2nix cabal://network-uri-2.6.1.0
> -      network-uri = self.callPackage ./network-uri.nix { };
> -      # cabal2nix cabal://ghc-heap-view-0.6.0
> -      ghc-heap-view = disableLibraryProfiling (self.callPackage ./ghc-heap-view.nix { });
> -
> -      # unmark broewn packages and do required modifications
> +      # unmark broken packages and do required modifications

These overrides are much better suited for the `pkgs/development/haskell-modules/configuration-common.nix` file.

Also the use of `unmarkBroken` is not the preferred approach here. If those packages actually compile, they should be marked unbroken by removing them from the broken list in `configuration-hackage2nix.yaml` so that everyone using nixpkgs can benefit from those packages.
