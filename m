From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Mon, 18 Apr 2022 21:47:42 +0000
Message-ID: <169232.rc852438019@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852434085@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852434085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852438019
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +14,23 @@ stdenv.mkDerivation rec {
> [...]
> -  makefile = "gccLinux64.mak";
> +  makefile =
> +    if stdenv.isDarwin then
> +      "ClangOSX64.mak"
> +    else
> +      "gccLinux64.mak";
> +
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

Seems it works:

```
~/Projects/nixpkgs fix-uasm-macos
❯ nix build .\#pkgsCross.aarch64-multiplatform.uasm

~/Projects/nixpkgs fix-uasm-macos 40s
❯ ./result/bin/uasm
UASM v2.55, Jan  1 1980, Masm-compatible assembler.
Portions Copyright (c) 1992-2002 Sybase, Inc. All Rights Reserved.
Source code is available under the Sybase Open Watcom Public License.

usage: UASM [ options ] filelist [@env_var]
Run "Uasm -?" or "Uasm -h" for more info
```

(Not sure if it didn't work before though).
