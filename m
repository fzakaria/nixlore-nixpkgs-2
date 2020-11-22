From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 3.1.0
Date: Sun, 22 Nov 2020 04:08:26 +0000
Message-ID: <102552.rc528278982@nixpkgs.nixlore.dev>
In-Reply-To: <102552.rc528206040@nixpkgs.nixlore.dev>
References: <102552@nixpkgs.nixlore.dev> <102552.rc528206040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102552#discussion_r528278982
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flood/default.nix b/pkgs/applications/networking/flood/default.nix
> @@ -0,0 +1,17 @@
> +{ pkgs, nodejs, nodePackages, stdenv, lib, ... }:
> +
> +let
> +  nodePackagesLocal = import ./node-composition.nix {

@timokau I based this on other node packages that are applications too, like this one: https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/pkgs/development/web/newman/node-packages.nix. There is other examples in nixpkgs too for node packages that brings its full dependency tree.

Why I preferred this approach in this package is that like many things in node ecosystem this package dependencies are always changing. Current master already have a completely different set of dependencies.
