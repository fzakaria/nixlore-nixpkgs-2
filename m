From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Mon, 16 Nov 2020 00:34:35 +0000
Message-ID: <103941.rc523839213@nixpkgs.nixlore.dev>
In-Reply-To: <103941.patch.d4905adc32a0@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.patch.d4905adc32a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r523839213
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnest2d/default.nix b/pkgs/development/libraries/libnest2d/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, cmake, clipper, nlopt, boost, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "4.8.0";

libnest2d is a third-party package that has been (hopefully temporarily) forked by Ultimaker, which explains why they didn't tag a release. Ultimaker's changes have been submitted upstream, but are not yet merged: https://github.com/tamasmeszaros/libnest2d/pull/18.

I think the version should be changed to `2020-10-09-unstable`, and comment should be added to the source saying we should switch to upstream if a release is made that contains the PR linked above.
