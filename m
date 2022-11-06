From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sun, 06 Nov 2022 22:05:35 +0000
Message-ID: <181764.rc1014900156@nixpkgs.nixlore.dev>
In-Reply-To: <181764.patch.dbf9333f2cdd@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.patch.dbf9333f2cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r1014900156
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1992,7 +1992,7 @@ lib.makeScope newScope (self: with self; {
>    }) {};
>  
>    # THIS IS A GENERATED FILE.  DO NOT EDIT!
> -  xdm = callPackage ({ stdenv, pkg-config, fetchurl, libX11, libXau, libXaw, libXdmcp, libXext, libXft, libXinerama, libXmu, libXpm, xorgproto, libXrender, libXt }: stdenv.mkDerivation {
> +  xdm = callPackage ({ stdenv, pkg-config, fetchurl, libX11, libXau, libXaw, libXdmcp, libXext, libXft, libXinerama, libXmu, libXpm, libxcrypt, xorgproto, libXrender, libXt }: stdenv.mkDerivation {

the changes to this file will be overriden once `./generate-expr-from-tarballs.pl tarballs.list` is run, moving this fix to overrides.nix in https://github.com/NixOS/nixpkgs/pull/199912
