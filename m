From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 16:30:46 +0000
Message-ID: <92708.rc554590757@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554590757
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,48 +1,40 @@
> -{ lib, stdenv, fetchurl, unzip, darwin }:
> -
> -# TODO: consider unvendoring various dependencies (libpng, libjpeg,
> -# libwebp, zlib, ...)
> +{ lib, stdenv, fetchsvn, darwin, libtiff
> +, libpng, zlib, libwebp, libraw, openexr, openjpeg
> +, libjpeg, jxrlib, pkgconfig, fetchpatch }:

```suggestion
, libjpeg, jxrlib, pkg-config }:
```

The `pkgconfig` is an alias (abac6afe93a60c6078c7d86b93fbbace4da3b363) that we should be looking to remove.
