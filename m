From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: fix webpack loader compatibility
Date: Sat, 04 Dec 2021 11:23:00 +0000
Message-ID: <148477.rc762416160@nixpkgs.nixlore.dev>
In-Reply-To: <148477.rc762162271@nixpkgs.nixlore.dev>
References: <148477@nixpkgs.nixlore.dev> <148477.rc762162271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148477#discussion_r762416160
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -1,5 +1,8 @@
> -{ lib, fetchFromGitHub, python3Packages, makeWrapper }:
> +{ lib, fetchFromGitHub, python3Packages, makeWrapper, fetchPypi }:
>  
> +let
> +  django-webpack-loader = import ./django-webpack-loader.nix { inherit lib fetchPypi; buildPythonPackage = python3Packages.buildPythonPackage; };
> +in

I was afraid this would be the case :/
What's the best approach: defining a django-webpack-loader_0_7_0 package?
