From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.hpack-dhall
Date: Wed, 07 Oct 2020 07:07:39 +0000
Message-ID: <99926.rc500783402@nixpkgs.nixlore.dev>
In-Reply-To: <99926.patch.8c5302f58d73@nixpkgs.nixlore.dev>
References: <99926@nixpkgs.nixlore.dev> <99926.patch.8c5302f58d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99926#discussion_r500783402
X-GitHub-Login: cdepillabout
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

Is this something you could report upstream?

If so, please create an issue upstream, and link to it here in this commit right above the `hpack-dhall = ` line.

We like to be able to have some way of tracking when these uses of `dontCheck` can be removed.
