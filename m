From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 23:21:42 +0000
Message-ID: <119922.rc618813652@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618764841@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618764841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618813652
X-GitHub-Login: alyssais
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

```diff
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index b6e7640b4fc..d964032d6c5 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -10316,9 +10316,7 @@ in
     libcCross1 =
       if stdenv.targetPlatform.libc == "msvcrt" then targetPackages.windows.mingw_w64_headers
       else if stdenv.targetPlatform.libc == "libSystem" then darwin.xcode
-      else if stdenv.targetPlatform.libc == "nblibc" then (targetPackages.netbsdCross.override (old: {
-          stdenv = old.stdenv.override { cc = null; extraAttrs.noCC = true; };
-        })).headers
+      else if stdenv.targetPlatform.libc == "nblibc" then targetPackages.netbsdCross.headers
       else null;
     binutils1 = wrapBintoolsWith {
       bintools = binutils-unwrapped;
```
