From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rst2html5: 1.9.4 -> 1.10.6
Date: Tue, 01 Dec 2020 02:57:10 +0000
Message-ID: <105489.rc533040835@nixpkgs.nixlore.dev>
In-Reply-To: <105489.rc532994151@nixpkgs.nixlore.dev>
References: <105489@nixpkgs.nixlore.dev> <105489.rc532994151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105489#discussion_r533040835
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rst2html5/default.nix b/pkgs/tools/text/rst2html5/default.nix
> @@ -1,19 +1,22 @@
> -{ stdenv, fetchurl, pythonPackages }:
> +{ lib, python3Packages }:
>  
> -pythonPackages.buildPythonPackage rec {
> +let
>    pname = "rst2html5";
> -  version = "1.9.4";
> +  version = "1.10.6";

`rec` scrambles the scope of its variables, and I don't think it is bad to "factor" a variable like `pname`.
