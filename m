From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Sun, 08 Aug 2021 10:53:49 +0000
Message-ID: <132082.rc684755171@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc684062629@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc684062629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r684755171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, fetchurl, openvpn, libxml2, autoPatchelfHook, dpkg }:
> +
> +let
> +  version = "3.10.0-1";
> +in stdenv.mkDerivation {
> +  pname = "nordvpn";
> +  inherit version;

You can safely use rec in mkDerivation. Let in does the same recursive shenanigans only in a more weird way.
