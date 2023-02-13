From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 13 Feb 2023 09:29:52 +0000
Message-ID: <209870.rc1104197511@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1103853058@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1103853058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1104197511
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

> If it's just a glorified `--disable-bootstrap`

No.

To make things completely clear: I have factored out the two-line change which is "just a glorified `--disable-bootstrap`" and submitted that as a separate PR: https://github.com/NixOS/nixpkgs/pull/216136
