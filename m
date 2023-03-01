From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyutils: fix build for s390
Date: Wed, 01 Mar 2023 18:32:32 +0000
Message-ID: <219030.rc1122155586@nixpkgs.nixlore.dev>
In-Reply-To: <219030.rc1122144472@nixpkgs.nixlore.dev>
References: <219030@nixpkgs.nixlore.dev> <219030.rc1122144472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219030#discussion_r1122155586
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/keyutils/default.nix b/pkgs/os-specific/linux/keyutils/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>      # Before removing this patch, please ensure the package still builds by running eg.
>      # nix-build -E 'with import ./. {}; pkgs.keyutils.override { stdenv = pkgs.llvmPackages_latest.stdenv; }'
>      ./0001-Remove-unused-function-after_eq.patch
> +
> +    # Fix build for s390-linux, where size_t is different from ptrdiff_t.
> +    (fetchurl {

1. https://github.com/NixOS/nixpkgs/blob/d8a62e205d4c8f88147bd18068a65b5eba5364e4/pkgs/os-specific/linux/keyutils/default.nix#L3-L6
2. It's better to use `fetchurl` instead of `fetchpatch` for patches that aren't generated, and so won't change under us.  It has fewer dependencies, and it doesn't depend on specifics of a single version of patchutils.
