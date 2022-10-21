From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 15:30:07 +0000
Message-ID: <186112.rc1001926142@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc1001720935@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc1001720935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r1001926142
X-GitHub-Login: jdelStrother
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

You mean in a separate pkgs/servers/search/manticoresearch/columnar.nix file? Or an entire new top-level package?
