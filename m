From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Tue, 09 May 2023 23:44:34 +0000
Message-ID: <230832.rc1189224049@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1188634672@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1188634672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189224049
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -1,22 +1,45 @@
> -{ lib, stdenv, writeScript, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
> -
> -buildFHSEnv rec {
> +{ lib, stdenv, writeScript, callPackage, buildFHSEnvChroot, bubblewrap, unwrapped ? callPackage ./runtime.nix {} }:
> +let
> +  make_empty_ocl_in_etc = stdenv.mkDerivation{  # a cheat to have OpenCL/vendors dir to bind at runtime

fixed
