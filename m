From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Tue, 06 Jun 2023 23:47:57 +0000
Message-ID: <235990.rc1220553289@nixpkgs.nixlore.dev>
In-Reply-To: <235990.rc1217640889@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.rc1217640889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1220553289
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -75,7 +75,9 @@ let
>                      then if lib.versionOlder version "1.78" then "mips1" else "mips"
>                      else if stdenv.hostPlatform.parsed.cpu.name == "s390x" then "s390x"
>                      else toString stdenv.hostPlatform.parsed.cpu.family}"
> -    "binary-format=${toString stdenv.hostPlatform.parsed.kernel.execFormat.name}"
> +    "binary-format=${if toString stdenv.hostPlatform.parsed.kernel.execFormat.name == "macho"

Turns out this was wrong anyway. In both gcc and clang the platform triplet env for Mach-O is `macho`:

https://sourcegraph.com/github.com/gcc-mirror/gcc@585c660f041c57694a61b3e65085af5a54431be4/-/blob/gcc/config/darwin-d.cc?L41:24
https://sourcegraph.com/github.com/llvm/llvm-project@fdb1a891b64c27522a2386a8025f8ad5c7e02bfb/-/blob/llvm/lib/TargetParser/Triple.cpp?L675:17
https://sourcegraph.com/github.com/llvm/llvm-project@fdb1a891b64c27522a2386a8025f8ad5c7e02bfb/-/blob/llvm/lib/TargetParser/Triple.cpp?L307:22
