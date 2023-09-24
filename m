From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add optional support for libcxx
Date: Sun, 24 Sep 2023 11:05:17 +0000
Message-ID: <257060.rc1335162680@nixpkgs.nixlore.dev>
In-Reply-To: <257060.patch.ba566bf79d87@nixpkgs.nixlore.dev>
References: <257060@nixpkgs.nixlore.dev> <257060.patch.ba566bf79d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257060#discussion_r1335162680
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, llvmPackages }:
> +{ lib, stdenv, llvmPackages, cxx ? false }:

cxx might collide with a package name one day:

```suggestion
# enableLibcxx will use the c++ headers from clang instead of gcc. This shouldn't have any effect on platforms that use clang as the default compiler already.
{ lib, stdenv, llvmPackages, enableLibcxx ? false }:
```
