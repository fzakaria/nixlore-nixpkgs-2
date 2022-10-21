From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 16:50:47 +0000
Message-ID: <186112.rc1001999977@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1001720935@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1001720935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1001999977
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,90 @@
> +{ lib, stdenv, fetchFromGitHub, fetchurl
> +, bison, cmake, flex
> +, boost, icu, mariadb-connector-c, re2
> +}:
> +let
> +  boost_static = boost.override { enableStatic = true; };
> +  columnar = stdenv.mkDerivation rec {

Hm not sure. If this dependency is only used in manticore we could leave it like this
