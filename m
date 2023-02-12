From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 18:48:44 +0000
Message-ID: <209870.rc1103857278@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1103853058@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1103853058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103857278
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

> I find "external bootstrap" as a nem very confusing.

I'm open to suggestions.

I don't want to call it "disable bootstrap" because we're not disabling it:  it is reimplemented (including the checksumStage!) in Nix.

So there needs to be an adjective in there when described from the nixpkgs perspective.  I'm not particularly attached to "external"; if there's a better adjective we should use that instead.
