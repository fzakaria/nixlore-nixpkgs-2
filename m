From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Fri, 05 Nov 2021 14:51:20 +0000
Message-ID: <128145.rc743729424@nixpkgs.nixlore.dev>
In-Reply-To: <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r743729424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -1,13 +1,20 @@
> -{ stdenv, fetchurl, python3Packages, makeWrapper
> -, enablePlayer ? true, libvlc, qt5, lib }:
> +{ stdenv, lib, fetchurl, python3Packages, makeWrapper
> +, libtorrent-rasterbar-1_2_x, qt5
> +}:
>  
> +let
> +  python = python3Packages.python;

This could probably be simplified by using python3 and python3.pkgs.
