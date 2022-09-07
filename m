From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.polysemy-zoo: fix dependencies
Date: Wed, 07 Sep 2022 14:51:29 +0000
Message-ID: <190058.rc964946677@nixpkgs.nixlore.dev>
In-Reply-To: <190058.patch.93c7eab278f9@nixpkgs.nixlore.dev>
References: <190058@nixpkgs.nixlore.dev> <190058.patch.93c7eab278f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190058#discussion_r964946677
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -222232,7 +222251,7 @@ self: {
>       }) {};
>  
>    "polysemy-zoo" = callPackage
> -    ({ mkDerivation, async, base, compact, constraints, containers
> +    ({ mkDerivation, async, base, compact, constraints_0_12, containers

You'll have to explicitly override `constraints` in `configuration-common.nix`.

Here's an example:

https://github.com/NixOS/nixpkgs/blob/599582499c548c8ad7f95dc0b2cb4d276795abeb/pkgs/development/haskell-modules/configuration-common.nix#L1478
