From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libicns: 0.8.1 -> unstable-2022-04-10
Date: Fri, 13 Oct 2023 20:53:28 +0000
Message-ID: <252255.rc1358835696@nixpkgs.nixlore.dev>
In-Reply-To: <252255.patch.99e0607c5a9c@nixpkgs.nixlore.dev>
References: <252255@nixpkgs.nixlore.dev> <252255.patch.99e0607c5a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252255#discussion_r1358835696
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libicns/default.nix b/pkgs/development/libraries/libicns/default.nix
> @@ -1,24 +1,18 @@
> -{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, libpng, openjpeg }:
> +{ lib, stdenv, fetchgit, autoreconfHook, pkg-config, libpng, openjpeg, zlib }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "libicns";
> -  version = "0.8.1";
> +  version = "unstable-2022-04-10";

Should be `0.8.1-unstable-2022-04-10`, based on [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/5e4c2ada4fcd54b99d56d7bd62f384511a7e2593/pkgs/README.md):

> - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
>
> Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.

(This is so that `0.8.1` < `0.8.1-unstable-2022-04-10` < `0.8.2` can be correctly compared, both manually and automatically.)
