From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak ghcide
Date: Tue, 15 Dec 2020 15:49:12 +0000
Message-ID: <106897.rc543461952@nixpkgs.nixlore.dev>
In-Reply-To: <106897.rc542369073@nixpkgs.nixlore.dev>
References: <106897@nixpkgs.nixlore.dev> <106897.rc542369073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106897#discussion_r543461952
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -100383,7 +100383,6 @@ self: {
>         license = stdenv.lib.licenses.asl20;
>         hydraPlatforms = stdenv.lib.platforms.none;
>         maintainers = with stdenv.lib.maintainers; [ maralorn ];
> -       broken = true;

Funfact: We couldn‘t even enter ghcide into the list of broken packages, because I am registered as its maintainer and the hackage2nix doesn‘t let you break maintained packages.

The issue is, that the last hackage-revision of ghcide introduced a test dependency on a package which does not exist on hackage. You can see, that cabal2nix passes it to the derivation with a `{ .. = null; }` and then marks the package as broken. But we have ghcide tests disabled anyways, so that it would actually build …
