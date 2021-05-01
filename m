From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 19:34:40 +0000
Message-ID: <121391.rc624554799@nixpkgs.nixlore.dev>
In-Reply-To: <121391.rc624553682@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.rc624553682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624554799
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
> @@ -1,6 +1,7 @@
> [...]
> -fetchurl {
> -  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/d202e2aff06500ede787ed63544476f6d41e9eb7.tar.gz";
> -  sha256 = "00hmclrhr3a2h9vshsl909g0zgymlamx491lkhwr5kgb3qx9sfh2";
> -}
> +let
> +  pin = builtins.fromJSON (builtins.readFile ./pin.json);
> +in
> +  fetchurl { inherit (pin) url sha256; }

Can you enlighten me as to who or what does actually use the passthru update script?

I am a bit sceptical because at least fetchgit didn‘t accept a passthru attribute.
