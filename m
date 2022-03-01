From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Tue, 01 Mar 2022 13:23:56 +0000
Message-ID: <157087.rc816763460@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.5c029ba214cd@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.5c029ba214cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r816763460
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alglib/default.nix b/pkgs/development/libraries/alglib/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, cmake, clang }:
> +
> +stdenv.mkDerivation rec {

You might be able to get away without using `rec`
```suggestion
stdenv.mkDerivation {
```
(`rec` makes it so you can access one element from this attrset in another element of the same one, but there's a performance hit FYI. Probably not that big of a deal.)
