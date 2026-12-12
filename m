From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdisk: Switch to fetching fixes from custom fork
Date: Sat, 12 Dec 2026 23:48:32 +0000
Message-ID: <601600.patch.d134524ba9a9@nixpkgs.nixlore.dev>
In-Reply-To: <601600@nixpkgs.nixlore.dev>
References: <601600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601600/commits/d134524ba9a9f57dd6881961e29d5dedc4fb17ac
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No good way to submit stuff to Apple, and hiding a collection of fixes in a distro-specific repo sucks, so this is the
next-best thing I guess...

Fixes musl compatibility, and various warnings.
---
 pkgs/by-name/pd/pdisk/cmdline.patch |  13 ----
 pkgs/by-name/pd/pdisk/package.nix   | 112 ++++++++++++++++++++--------
 2 files changed, 81 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/pd/pdisk/cmdline.patch

diff --git a/pkgs/by-name/pd/pdisk/cmdline.patch b/pkgs/by-name/pd/pdisk/cmdline.patch
deleted file mode 100644
index 42642dbcf676..000000000000
--- a/pkgs/by-name/pd/pdisk/cmdline.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/cmdline.c	2021-10-05 22:29:41.000000000 -0700
-+++ a/cmdline.c	2024-05-30 12:05:29.146787602 -0700
-@@ -22,10 +22,8 @@
-  * @APPLE_LICENSE_HEADER_END@
-  */
- #include <stdio.h>
--#ifndef __linux__
- #include <stdlib.h>
- #include <unistd.h>
--#endif
- #include <string.h>
- #include <errno.h>
- #include <fcntl.h>
diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
index 772dd2353c4d..b64ce756d023 100644
--- a/pkgs/by-name/pd/pdisk/package.nix
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -4,13 +4,13 @@
   fetchFromGitHub,
   fetchpatch,
   installShellFiles,
-  libbsd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdisk";
   version = "0.10";
 
+  # Official source upload
   src = fetchFromGitHub {
     owner = "apple-oss-distributions";
     repo = "pdisk";
@@ -18,41 +18,83 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+gBgnk/1juEHE0nXaz7laUaH7sxrX5SzsLGr0PHsdHs=";
   };
 
+  # Patches from fork
   patches = [
     # Fix makefile for Unix
     (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/makefile.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
-      sha256 = "sha256-mLFclu8IlDN/gxNTI7Kei6ARketlAhJRu8ForFUzFU0=";
+      name = "1001-pdisk-makefile-Add-missing-source-and-object-files.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/f85d8870a858742b6129377056c1e23fbfb685cf.patch";
+      hash = "sha256-jeq8yFbLj4n4gWaGXLpse0NXpduJs7/4cbc1rtR9Fv4=";
     })
+
     # Fix lseek usage in file_media.c
     (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/file_media.c.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
-      sha256 = "sha256-CCq5fApwx6w1GKDrgP+0nUdQy/5z5ON7/fdp4M63nko=";
+      name = "1002-pdisk-file_media.c-Switch-llseek-to-lseek.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/30eca7e25689a87a61fdbddcad677db0b6c3aff4.patch";
+      hash = "sha256-81+aR12iyStsnUoGTKhMXjQZ3pKtvJyUYseZ+ZihNVQ=";
     })
+
     # Fix open_partition_map call in cvt_pt.c
     (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/cvt_pt.c.patch?h=pdisk&id=39dc371712d2f7dbd38f6e8ddc6ba661faa1a7a9";
-      sha256 = "sha256-jScPfzt9/fQHkf2MfHLvYsh/Rw2NZZXkzZiiVo8F5Mc=";
+      name = "1003-pdisk-cvt_pt.c-Fix-missing-argument-to-open_partition_map.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/d0def88cd71be3d23603abc5bcd49246f85a9829.patch";
+      hash = "sha256-2hX/ltJZsx7RcSoGXedwaEOGoSPlsOL5ycO6bKR1Qqk=";
     })
+
     # Replace removed sys_nerr and sys_errlist with strerror
     (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/linux_strerror.patch?h=pdisk&id=d0c930ea8bcac008bbd0ade1811133a625caea54";
-      sha256 = "sha256-HGJIS+vTn6456KtaETutIgTPPBm2C9OHf1anG8yaJPo=";
+      name = "1004-pdisk-errors.c-Replace-sys_nerr-and-sys_errlist-with-strerror-on-Linux.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/d23e1b90f107cf30093f5cec7ac72549a965bff1.patch";
+      hash = "sha256-nfYdZfJBeOgm65xJcuIGUgBdJ7eoopCnLO09Cp5+gnM=";
     })
 
     # Fix missing includes on Linux
-    ./cmdline.patch
+    (fetchpatch {
+      name = "1005-pdisk-cmdline.c-Fix-missing-includes-on-Linux.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/b8f218e9f52aafba106584f3a724701357a41d07.patch";
+      hash = "sha256-uE5iOnsM8PYiVfUxeDvbqdyYS0TwcCmJZEv++4C6HT4=";
+    })
+
+    # Set required C standard
+    (fetchpatch {
+      name = "1006-pdisk-makefile-Set-C-standard.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/5f6b67c2f3b11fab38f653d1fece5a8e7deff72f.patch";
+      hash = "sha256-GmAT7X3y4zRyI8Q+Rxfs6vLSBJFIjkY2G9MgtH8VlLQ=";
+    })
+
+    # Make off_t/lseek stuff more consistent, fixes building w/ musl
+    (fetchpatch {
+      name = "1007-pdisk-file_media.c-Unified-off_t-lseek-stuff.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/3c87a0a7dac6f30b593e3f16638756adac23539b.patch";
+      hash = "sha256-X8hWQUY/zf7wY+HXsCD89XRTqK0+FXPPLJxVyjSFGKA=";
+    })
+
+    # Drop ObjectiveC-ism
+    (fetchpatch {
+      name = "1008-pdisk-cmdline.c-Change-import-to-include.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/9776b9295aee4c784d0c723c75faa422d1651581.patch";
+      hash = "sha256-T8bX4+dLvRjnUZZ5a7R+ccJL0nXKL/xUfLRc3D6TPbE=";
+    })
+
+    # Fix use-after-free warning (not actual use-after-free)
+    (fetchpatch {
+      name = "1009-pdisk-io.c-Fix-use-after-free-warning.patch";
+      url = "https://codeberg.org/OPNA2608/pdisk-patched/commit/0746d5cabb2291175d1940a5c7f19aea25fa648f.patch";
+      hash = "sha256-L03PjonFHP1NIP3AhCeSXAng6Wv0zkeGkgcs0300IeM=";
+    })
   ];
 
-  postPatch = ''
-    substituteInPlace makefile \
-      --replace-fail 'cc' '${stdenv.cc.targetPrefix}cc' \
-      --replace-fail 'CFLAGS = ' 'CFLAGS = -std=c99 '
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace makefile \
-      --replace-fail '-lbsd' '-framework CoreFoundation -framework IOKit'
-  '';
+  postPatch =
+    # Cross correctness
+    ''
+      substituteInPlace makefile \
+        --replace-fail 'cc' '${stdenv.cc.targetPrefix}cc'
+    ''
+    # Need some frameworks on macOS
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace makefile \
+        --replace-fail 'cc -o' 'cc -framework CoreFoundation -framework IOKit -o'
+    '';
 
   strictDeps = true;
 
@@ -60,12 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libbsd
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
-
   enableParallelBuilding = true;
 
   installPhase = ''
@@ -82,12 +118,26 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Low-level Apple partition table editor for Linux, OSS Apple version";
-    homepage = "https://github.com/apple-oss-distributions/pdisk";
-    license = with lib.licenses; [
-      hpnd # original license statements seems to match this (in files that are shared with mac-fdisk)
-      apple-psl10 # new files
-    ];
+    description = "Low-level Apple partition table editor for Linux, OSS Apple version w/ patches";
+    longDescription = ''
+      pdisk is an editor for Apple's 68k & PowerPC partition scheme called APM (Apple Partition Map),
+      developed for the MkLinux project:
+      https://www.mklinux.org
+
+      Official releases of pdisk are part of Apple's open source releases:
+      https://github.com/apple-oss-distributions/pdisk
+
+      Due to bitrot in the non-macOS parts of the codebase, patches from the following fork are being
+      used:
+      https://codeberg.org/OPNA2608/pdisk-patched
+    '';
+    homepage = "https://codeberg.org/OPNA2608/pdisk-patched";
+    license =
+      with lib.licenses;
+      AND [
+        hpnd # original license statements seems to match this (in files that are shared with mac-fdisk)
+        apple-psl10 # new files
+      ];
     mainProgram = "pdisk";
     maintainers = with lib.maintainers; [ OPNA2608 ];
     platforms = lib.platforms.unix;
