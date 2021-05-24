From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Mon, 24 May 2021 13:20:39 +0000
Message-ID: <123393.rc637939313@nixpkgs.nixlore.dev>
In-Reply-To: <123393.rc637559496@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev> <123393.rc637559496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#discussion_r637939313
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -1,29 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libjpeg, zlib
> -, openssl, libwebp, catch }:
> +{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libiconv
> +, libjpeg, zlib, openssl, libwebp, catch }:
>  
>  stdenv.mkDerivation rec {
>    pname = "arc_unpacker-unstable";

I believe the official policy is to put "unstable" in the name per the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md#package-naming-sec-package-naming):

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

I'm assuming that "name" in this context means `pname`.
