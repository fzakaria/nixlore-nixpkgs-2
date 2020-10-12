From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.hpack-dhall
Date: Mon, 12 Oct 2020 19:53:06 +0000
Message-ID: <99926.rc503501141@nixpkgs.nixlore.dev>
In-Reply-To: <99926.rc500783402@nixpkgs.nixlore.dev>
References: <99926@nixpkgs.nixlore.dev> <99926.rc500783402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99926#discussion_r503501141
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -137,6 +137,11 @@ self: super: {
>      then addBuildDepend super.halive pkgs.darwin.apple_sdk.frameworks.AppKit
>      else super.halive;
>  
> +  # Test suite fails due golden tests checking text representation
> +  # of normalized dhall expressions, and newer dhall versions format
> +  # differently.
> +  hpack-dhall = dontCheck super.hpack-dhall;

It is already in master, but not in release: https://github.com/cabalism/hpack-dhall/commit/5049aa4dd9dc79b41d11e2c72dffddd9bc92b203
