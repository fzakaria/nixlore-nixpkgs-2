From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glibc: 2.34-115 -> 2.35-30
Date: Sun, 27 Mar 2022 17:49:15 +0000
Message-ID: <165979.patch.074b5a7d192f@nixpkgs.nixlore.dev>
In-Reply-To: <165979@nixpkgs.nixlore.dev>
References: <165979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165979/commits/074b5a7d192f583603305596e3755a3b3819dd11
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://sourceware.org/pipermail/libc-alpha/2022-February/136040.html
---
 ...l-usage-of-BASH-or-BASH-in-installed.patch |   8 +++----
 .../libraries/glibc/2.35-master.patch.gz      | Bin 0 -> 27689 bytes
 pkgs/development/libraries/glibc/common.nix   |  22 +++++++-----------
 3 files changed, 12 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/libraries/glibc/2.35-master.patch.gz

diff --git a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
index 45bad2867e90..887257cfe679 100644
--- a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
+++ b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
@@ -41,7 +41,7 @@ index 9697fbe0b4..279fe59ac6 100755
 @@ -1,4 +1,4 @@
 -#!/bin/bash
 +#! @BASH@
- # Copyright (C) 1999-2021 Free Software Foundation, Inc.
+ # Copyright (C) 1999-2022 Free Software Foundation, Inc.
  # This file is part of the GNU C Library.
  # Contributed by Ulrich Drepper <drepper@gnu.org>, 1999.
 diff --git a/elf/Makefile b/elf/Makefile
@@ -73,7 +73,7 @@ index ba736464ac..57442bc3f2 100644
 @@ -1,4 +1,4 @@
 -#!/bin/bash
 +#! @BASH@
- # Copyright (C) 1996-2021 Free Software Foundation, Inc.
+ # Copyright (C) 1996-2022 Free Software Foundation, Inc.
  # This file is part of the GNU C Library.
  
 diff --git a/elf/sotruss.sh b/elf/sotruss.sh
@@ -83,7 +83,7 @@ index 003cf4d825..fd4da80244 100755
 @@ -1,4 +1,4 @@
 -#!/bin/bash
 +#! @BASH@
- # Copyright (C) 2011-2021 Free Software Foundation, Inc.
+ # Copyright (C) 2011-2022 Free Software Foundation, Inc.
  # This file is part of the GNU C Library.
  
 diff --git a/malloc/Makefile b/malloc/Makefile
@@ -109,7 +109,7 @@ index 0645f09911..c1cd4e23b7 100755
 @@ -1,4 +1,4 @@
 -#!/bin/bash
 +#! @BASH@
- # Copyright (C) 1999-2021 Free Software Foundation, Inc.
+ # Copyright (C) 1999-2022 Free Software Foundation, Inc.
  # This file is part of the GNU C Library.
  # Contributed by Ulrich Drepper <drepper@gnu.org>, 1999.
 diff --git a/timezone/Makefile b/timezone/Makefile
diff --git a/pkgs/development/libraries/glibc/2.35-master.patch.gz b/pkgs/development/libraries/glibc/2.35-master.patch.gz
new file mode 100644
index 0000000000000000000000000000000000000000..c16a7a3f373f1994d7a74bddcd5135f54dd50dfe
GIT binary patch
literal 27689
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
R`GkLr>z!KO%*|(H004<)2^#<a

literal 0
HcmV?d00001

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 47aa304e7d39..c8a49b6839dc 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -43,9 +43,9 @@
 } @ args:
 
 let
-  version = "2.34";
-  patchSuffix = "-115";
-  sha256 = "sha256-RNJqH+ILiFOkj0cOrQHkJ56GmsFJsZXdpORKGV2YGrI=";
+  version = "2.35";
+  patchSuffix = "-30";
+  sha256 = "sha256-USNzL2tnzNMZMF79OZlx1YWSEivMKmUYob0lEN0M9S4=";
 in
 
 assert withLinuxHeaders -> linuxHeaders != null;
@@ -62,14 +62,14 @@ stdenv.mkDerivation ({
   patches =
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
-          $ git fetch --all -p && git checkout origin/release/2.34/master && git describe
-          glibc-2.34-115-gd5d1c95aaf
-          $ git show --minimal --reverse glibc-2.34.. | gzip -9n --rsyncable - > 2.34-master.patch.gz
+          $ git fetch --all -p && git checkout origin/release/2.35/master && git describe
+          glibc-2.35-30-g9be62976af
+          $ git show --minimal --reverse glibc-2.35.. | gzip -9n --rsyncable - > 2.35-master.patch.gz
 
          To compare the archive contents zdiff can be used.
-          $ zdiff -u 2.34-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.34-master.patch.gz
+          $ zdiff -u 2.35-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.35-master.patch.gz
        */
-      ./2.34-master.patch.gz
+      ./2.35-master.patch.gz
 
       /* Allow NixOS and Nix to handle the locale-archive. */
       ./nix-locale-archive.patch
@@ -115,12 +115,6 @@ stdenv.mkDerivation ({
         sha256 = "091bk3kyrx1gc380gryrxjzgcmh1ajcj8s2rjhp2d2yzd5mpd5ps";
       })
 
-      /* Provide utf-8 locales by default, so we can use it in stdenv without depending on our large locale-archive. */
-      (fetchurl {
-        url = "https://salsa.debian.org/glibc-team/glibc/raw/49767c9f7de4828220b691b29de0baf60d8a54ec/debian/patches/localedata/locale-C.diff";
-        sha256 = "0irj60hs2i91ilwg5w7sqrxb695c93xg0ik7yhhq9irprd7fidn4";
-      })
-
       ./fix-x64-abi.patch
 
       /* https://github.com/NixOS/nixpkgs/pull/137601 */
