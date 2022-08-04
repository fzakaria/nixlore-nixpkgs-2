From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 08:35:58 +0000
Message-ID: <183099.rc937506720@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937150555@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937150555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937506720
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchzip, pkg-config, libusb, systemdMinimal, ... }:
> +let
> +  libSuffix = if stdenv.isDarwin then "dylib" else "so";
> +  binDirPrefix = if stdenv.isDarwin then "osx_" else "linux_";
> +in
> +stdenv.mkDerivation {

Ah, I see, it is needed for the version.
