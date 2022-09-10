From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {jam,ftjam}: set target-specific macros correctly when cross compiling
Date: Sat, 10 Sep 2022 21:54:51 +0000
Message-ID: <190248.rc967707079@nixpkgs.nixlore.dev>
In-Reply-To: <190248.rc967671486@nixpkgs.nixlore.dev>
References: <190248@nixpkgs.nixlore.dev> <190248.rc967671486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190248#discussion_r967707079
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
> @@ -1,7 +1,9 @@
> -{ lib, stdenv, fetchurl, bison, buildPackages }:
> +{ lib, stdenv, fetchurl, bison, buildPackages, pkgsBuildTarget }:

Hmm, I'm not sure I understand what you're asking for -- should I have to set `pkgsBuildTarget` to something explicitly in the `callPackage` for this package in `all-packages.nix`?

`pkgsBuildTarget` seems to work as-is for me, i.e., when I include `jam` in a `nativeBuildInputs` for another package and then cross-compile that package, it correctly represents the set of packages that run on the builder and produce binaries for the cross-compilation target. Does that not work for you? :< If it helps, I was building #190105 as e.g. `pkgsCross.s390x.p4`.
