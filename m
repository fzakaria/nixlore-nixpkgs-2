From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: disable optimizations
Date: Fri, 05 Jun 2020 06:02:58 +0000
Message-ID: <89489.rc435706633@nixpkgs.nixlore.dev>
In-Reply-To: <89489.rc435492015@nixpkgs.nixlore.dev>
References: <89489@nixpkgs.nixlore.dev> <89489.rc435492015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89489#discussion_r435706633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -99,31 +100,6 @@ in with passthru; stdenv.mkDerivation {
> [...]
>      (./. + "/${sourceVersion.major}.${sourceVersion.minor}/no-ldconfig.patch")
> -  ] ++ optionals stdenv.isLinux [
> -    # Optimize symbol tables for the sake of dynamic linking.
> -    # Significant for Python because of extension modules.
> -    (
> -      if pythonAtLeast "3.8" then
> -        fetchpatch {
> -          url = "https://salsa.debian.org/cpython-team/python3/-/raw/3.8.3rc1-1/debian/patches/link-opt.diff";

yes, it *should* be, yet ofborg complains.
