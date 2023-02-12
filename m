From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 19:06:25 +0000
Message-ID: <209870.rc1103859782@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1103853058@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1103853058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103859782
X-GitHub-Login: trofi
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

That is a `gcc` derivation. If we consider it as a `gcc` package don't you just pass `--disable-bootstrap`? Or you build `gcc` derivation twice under the hood using this flag?

If it's just a glorified `--disable-bootstrap` I would call it that. If it implements the two builds it should state it explicitly at least in the comment.
