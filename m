From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Sun, 02 Jul 2023 11:33:14 +0000
Message-ID: <237651.rc1249454987@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1236970718@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1236970718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1249454987
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, stdenv, makeWrapper, buildMaven, maven, jdk8 }:
> +let
> +  settings = (buildMaven ./project-info.json).settings;

Had to rebase from master but done :) it's not possible to do the `finalAttrs` pattern with `buildMavenPackage`, is it? only `stdenv.mkDerivation` I assume. If not, is there a better pattern than wrapping the whole derivation in `rec`?
