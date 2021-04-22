From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 23:18:31 +0000
Message-ID: <119922.rc618812560@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618764841@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618764841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618812560
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10316,7 +10316,9 @@ in
>      libcCross1 =
>        if stdenv.targetPlatform.libc == "msvcrt" then targetPackages.windows.mingw_w64_headers
>        else if stdenv.targetPlatform.libc == "libSystem" then darwin.xcode
> -      else if stdenv.targetPlatform.libc == "nblibc" then netbsd.headers
> +      else if stdenv.targetPlatform.libc == "nblibc" then (targetPackages.netbsdCross.override (old: {
> +          stdenv = old.stdenv.override { cc = null; extraAttrs.noCC = true; };

This failed for me with errors like
```
In file included from ../../../gcc-10.2.0/libgcc/../gcc/tsystem.h:44,
                 from ../../../gcc-10.2.0/libgcc/libgcc2.c:27:
/build/build/gcc/include/stddef.h:50:10: fatal error: machine/ansi.h: No such file or directory
   50 | #include <machine/ansi.h>
      |          ^~~~~~~~~~~~~~~~
```
