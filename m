From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 19:05:05 +0000
Message-ID: <209870.rc1103859523@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1103853058@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1103853058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103859523
X-GitHub-Login: K900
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

I don't really have any particular preference, just throwing ideas out there.
