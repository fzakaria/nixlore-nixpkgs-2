From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 13 Feb 2023 19:15:51 +0000
Message-ID: <209870.rc1104915110@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1103853058@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1103853058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1104915110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -27,6 +27,15 @@
>  , cloog # unused; just for compat with gcc4, as we override the parameter on some places
>  , buildPackages
>  , libxcrypt
> +, nukeReferences
> +, callPackage
> +, enableGdbPlugin ? enablePlugin
> +# perform the bootstrap in Nix and configure with `--disable-internal-bootstrap`

> How about "Nix-driven bootstrap"?

I like this a lot, especially because I can use the same terminology to explain other things, like why `crate2nix` is so much better than `buildRustPackage`.

I've changed the name from "external bootstrap" to "nix driven bootstrap": 90b4b2817c5ba925af3bfd21139a8e493c0be347
