From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crccheck: 0.6 -> 1.0
Date: Tue, 19 Jan 2021 18:17:27 +0000
Message-ID: <109961.rc560386423@nixpkgs.nixlore.dev>
In-Reply-To: <109961.rc560267316@nixpkgs.nixlore.dev>
References: <109961@nixpkgs.nixlore.dev> <109961.rc560267316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109961#discussion_r560386423
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
> @@ -1,18 +1,21 @@
> [...]
> +{ lib, stdenv, buildPythonPackage, fetchPypi, isPy3k
>  , nose }:
>  
> -buildPythonPackage rec {
> +let
>    pname = "crccheck";
> -  version = "0.6";
> +  version = "1.0";

And I prefer to use let blocks to avoid recursive attribute sets because they increase the scope complexity.
