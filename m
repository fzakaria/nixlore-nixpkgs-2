From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Mon, 08 May 2023 12:14:24 +0000
Message-ID: <229852.rc1187375101@nixpkgs.nixlore.dev>
In-Reply-To: <229852.rc1186482204@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev> <229852.rc1186482204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#discussion_r1187375101
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/keyutils/default.nix b/pkgs/os-specific/linux/keyutils/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      ./conf-symlink.patch
>      # This patch solves a duplicate symbol error when building with a clang stdenv
>      # Before removing this patch, please ensure the package still builds by running eg.
> -    # nix-build -E 'with import ./. {}; pkgs.keyutils.override { stdenv = pkgs.llvmPackages_latest.stdenv; }'
> +    # nix-build -E 'with import ./. {}; pkgs.keyutils.override { stdenv = pkgs.llvmPackages_14.stdenv; }'

Agreed.  I've changed it to `pkgs.clangStdenv`.
