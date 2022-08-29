From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Mon, 29 Aug 2022 10:21:14 +0000
Message-ID: <186112.rc957148582@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc956780164@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc956780164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r957148582
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, fetchFromGitHub, lib, platforms,
> +  mariadb, mariadb-connector-c,
> +  boost, cmake, bison, icu, flex, }:

Would you rather format like this, or shall I just run nixpkgs-fmt on it? Not sure if that's officially endorsed yet, but FWIW that results in:


```nix
{ stdenv
, fetchFromGitHub
, lib
, platforms
, mariadb
, mariadb-connector-c
, boost
, cmake
, bison
, icu
, flex
,
}:

let
  columnar = fetchFromGitHub {
    owner = "manticoresoftware";
    repo = "columnar";
    rev = "b211815f";
    sha256 = "sha256-7oWqa1P1sGUkaTuMLWz36KhR42SjEWQo/4g+JKAsJOU=";
  };
in


```
