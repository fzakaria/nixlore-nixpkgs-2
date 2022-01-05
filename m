From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Wed, 05 Jan 2022 06:59:38 +0000
Message-ID: <153441.rc778584973@nixpkgs.nixlore.dev>
In-Reply-To: <153441.patch.a655bc02a78c@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev> <153441.patch.a655bc02a78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#discussion_r778584973
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -1,5 +1,4 @@
> -{ stdenv, lib, coreutils }:
> -
> +{ darwin, llvmPackages_13, stdenv, lib, coreutils }:

We almost never import `darwin` as a whole. Instead import just the needed parts:
```suggestion
{ lib, stdenv, binutils-unwrapped, llvmPackages_13, coreutils }:
```
This will require placing `inherit (darwin) binutils-unwrapped;` to the all-packages.nix. This allows to ensure an adequate interface for doing overrides.
