From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiff-backup: 1.3.3 -> 2.0.5
Date: Wed, 14 Jul 2021 01:11:14 +0000
Message-ID: <129992.rc669209397@nixpkgs.nixlore.dev>
In-Reply-To: <129992.patch.aab4b6b4933d@nixpkgs.nixlore.dev>
References: <129992@nixpkgs.nixlore.dev> <129992.patch.aab4b6b4933d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129992#discussion_r669209397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rdiff-backup/default.nix b/pkgs/tools/backup/rdiff-backup/default.nix
> @@ -1,23 +1,36 @@
> -{lib, fetchurl, python2Packages, librsync, gnused }:
> +{ lib, python3Packages, librsync }:
>  
> -python2Packages.buildPythonApplication {
> -  name = "rdiff-backup-1.3.3";
> +let
> +  pypkgs = python3Packages;

If you add ``with python3.pkgs; `` to the callPackages function in all-packages.nix we can just use buildPythonApplication, fetchPypi, etc. as inputs.
