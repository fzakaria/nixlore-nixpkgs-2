From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 20 Nov 2021 18:56:40 +0000
Message-ID: <146583.rc753703491@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc753699463@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc753699463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r753703491
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchurl, fetchpatch, buildPackages
> +{ stdenv, lib, fetchurl, fetchpatch, buildPackages, pkgs

Do you mean introduce `pkgsCross` and `mesa` here to implement `tests.doesNotRelyOnTargetPlatform` below? That's would be more wired that introducing itself from arguments and also use `self` below.

Note that we cannot write `pkgsCross.aarch64-multiplatform.buildPackages.mesa == self` in the test. Otherwise overriding will definitely break the test. Since we doesn't have something like `makeDrvCrossAarch64 self == self`, my best approach is just the current diff.
