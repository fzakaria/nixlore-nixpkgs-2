From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:46:27 +0000
Message-ID: <209870.rc1103834215@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093839690@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093839690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103834215
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
> @@ -0,0 +1,166 @@
> [...]
> +, langCC
> +, langJit
> +, enablePlugin
> +, profiledCompiler
> +, enableExternalBootstrap
> +, enableLibGccOutput
> +}:
> +

> This file needs a comment what it tries to achieve. Does it just build gcc?

It contains 99% of this PR's changes to `gcc`.

It exists in order to avoid copying and pasting the same block of code into multiple `gcc/${version}/default.nix` files.  Those are already a minefield every time we make a change to the duplicated code blocks.
