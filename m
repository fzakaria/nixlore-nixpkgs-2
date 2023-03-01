From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyutils: fix build for s390
Date: Wed, 01 Mar 2023 18:20:46 +0000
Message-ID: <219030.rc1122144472@nixpkgs.nixlore.dev>
In-Reply-To: <219030.patch.d8a62e205d4c@nixpkgs.nixlore.dev>
References: <219030@nixpkgs.nixlore.dev> <219030.patch.d8a62e205d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219030#discussion_r1122144472
X-GitHub-Login: SuperSandro2000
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

Did you try using fetchpatch?
