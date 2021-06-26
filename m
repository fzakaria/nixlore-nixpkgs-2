From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: fix x86_64-darwin build
Date: Sat, 26 Jun 2021 14:56:08 +0000
Message-ID: <128204.rc659177324@nixpkgs.nixlore.dev>
In-Reply-To: <128204.patch.9fdc5e10eea0@nixpkgs.nixlore.dev>
References: <128204@nixpkgs.nixlore.dev> <128204.patch.9fdc5e10eea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128204#discussion_r659177324
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -1,11 +1,9 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchurl, pkgs }:

```suggestion
{ lib, stdenv, fetchurl, darwin }:
```
I think you can depend directly on `darwin` instead of `pkgs` (that seems what some other packages do, at least).
