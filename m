From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvdo: 8.2.0.2 -> 8.2.1.6; unbreak
Date: Sun, 14 May 2023 19:44:11 +0000
Message-ID: <231813.rc1193199433@nixpkgs.nixlore.dev>
In-Reply-To: <231813.rc1193161051@nixpkgs.nixlore.dev>
References: <231813@nixpkgs.nixlore.dev> <231813.rc1193161051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231813#discussion_r1193199433
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvdo/default.nix b/pkgs/os-specific/linux/kvdo/default.nix
> @@ -1,16 +1,19 @@
> -{ stdenv, lib, fetchFromGitHub, vdo, kernel }:
> +{ stdenv, lib, fetchFromGitHub, vdo, kernel, pahole }:
>  
>  stdenv.mkDerivation rec {
> -  inherit (vdo) version;
> +  inherit (vdo);
>    pname = "kvdo";
> +  version = "8.2.1.6"; # bump this version with vdo

`nixosTests.lvm2.lvm-vdo-linux-5_15` already exists and is working fine!
