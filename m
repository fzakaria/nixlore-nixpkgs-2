From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: fix webpack loader compatibility
Date: Sun, 05 Dec 2021 02:00:01 +0000
Message-ID: <148477.rc762499697@nixpkgs.nixlore.dev>
In-Reply-To: <148477.rc762162271@nixpkgs.nixlore.dev>
References: <148477@nixpkgs.nixlore.dev> <148477.rc762162271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148477#discussion_r762499697
X-GitHub-Login: Pacman99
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

Maybe like this: https://github.com/NixOS/nixpkgs/blob/894fb34b239d37acbd670f0322a6739a8d668916/pkgs/top-level/python-packages.nix#L7889

I feel like adding a `django-webpack-loader_0_7_0` package is unnecessary and would clutter  `pythonPackages` if its only used for seahub.
