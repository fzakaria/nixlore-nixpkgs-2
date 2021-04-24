From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: 2016.1 -> 2020.2
Date: Sat, 24 Apr 2021 20:04:11 +0000
Message-ID: <120531.rc619703167@nixpkgs.nixlore.dev>
In-Reply-To: <120531.patch.55e51a818428@nixpkgs.nixlore.dev>
References: <120531@nixpkgs.nixlore.dev> <120531.patch.55e51a818428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120531#discussion_r619703167
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qhull/default.nix b/pkgs/development/libraries/qhull/default.nix
> @@ -1,13 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, cmake }:
>  
> -stdenv.mkDerivation {
> -  name = "qhull-2016.1";
> +stdenv.mkDerivation rec {
> +  pname = "qhull";
> +  version = "8.0.2";

It seems that the stable release versioning scheme is year-based. Could you change the version to `2020.2`, with `rev = version;`?
