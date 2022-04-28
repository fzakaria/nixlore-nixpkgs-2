From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumake: move $out/include/gnumake.h to dev output, remove default include dir which pointed to $out/include
Date: Thu, 28 Apr 2022 01:45:37 +0000
Message-ID: <170712.patch.e385edaf47c7@nixpkgs.nixlore.dev>
In-Reply-To: <170712@nixpkgs.nixlore.dev>
References: <170712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170712/commits/e385edaf47c7e9c778f8d1bb02f5f4acb15826c6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnumake/0001-No-impure-bin-sh.patch       |  6 ++--
 .../gnumake/0002-remove-impure-dirs.patch     | 33 +++++++++++--------
 .../tools/build-managers/gnumake/default.nix  |  2 +-
 3 files changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/0001-No-impure-bin-sh.patch b/pkgs/development/tools/build-managers/gnumake/0001-No-impure-bin-sh.patch
index 58ee2d6fe09b..76c5472c4978 100644
--- a/pkgs/development/tools/build-managers/gnumake/0001-No-impure-bin-sh.patch
+++ b/pkgs/development/tools/build-managers/gnumake/0001-No-impure-bin-sh.patch
@@ -1,4 +1,4 @@
-From e00a5257a6ca5fedbf68b09eee7df3502971a057 Mon Sep 17 00:00:00 2001
+From d64b63a96986164f6dcb7ed21d6b21c5dfcdf8e9 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
 Date: Sat, 24 Apr 2021 10:11:40 +0200
 Subject: [PATCH 1/2] No impure bin sh
@@ -18,7 +18,7 @@ hard-coded has some advantages:
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/src/job.c b/src/job.c
-index ae1f18b..6b4ddb3 100644
+index ae1f18b9..6b4ddb36 100644
 --- a/src/job.c
 +++ b/src/job.c
 @@ -77,7 +77,7 @@ char * vms_strsignal (int status);
@@ -31,5 +31,5 @@ index ae1f18b..6b4ddb3 100644
  
  #endif
 -- 
-2.31.1
+2.35.3
 
diff --git a/pkgs/development/tools/build-managers/gnumake/0002-remove-impure-dirs.patch b/pkgs/development/tools/build-managers/gnumake/0002-remove-impure-dirs.patch
index e62aee7d9993..5384a4ae84f0 100644
--- a/pkgs/development/tools/build-managers/gnumake/0002-remove-impure-dirs.patch
+++ b/pkgs/development/tools/build-managers/gnumake/0002-remove-impure-dirs.patch
@@ -1,21 +1,24 @@
-From 795d63d3c8b5c0dbb7e544954f75507b371b7228 Mon Sep 17 00:00:00 2001
+From e86e384c4d164a76c36fec8158f9de3fe3573ced Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
 Date: Sat, 24 Apr 2021 10:20:16 +0200
 Subject: [PATCH 2/2] remove impure dirs
 
 ---
- src/read.c   | 3 ---
- src/remake.c | 2 --
- 2 files changed, 5 deletions(-)
+ src/read.c   | 6 ------
+ src/remake.c | 4 ----
+ 2 files changed, 10 deletions(-)
 
 diff --git a/src/read.c b/src/read.c
-index fa197fb..defacfb 100644
+index fa197fb8..4f391928 100644
 --- a/src/read.c
 +++ b/src/read.c
-@@ -109,9 +109,6 @@ static const char *default_include_directories[] =
- #endif
-     INCLUDEDIR,
- #ifndef _AMIGA
+@@ -106,12 +106,6 @@ static const char *default_include_directories[] =
+ /* This completely up to the user when they install MSVC or other packages.
+    This is defined as a placeholder.  */
+ # define INCLUDEDIR "."
+-#endif
+-    INCLUDEDIR,
+-#ifndef _AMIGA
 -    "/usr/gnu/include",
 -    "/usr/local/include",
 -    "/usr/include",
@@ -23,18 +26,20 @@ index fa197fb..defacfb 100644
      0
    };
 diff --git a/src/remake.c b/src/remake.c
-index fb237c5..94bff7d 100644
+index fb237c5e..94cf66f0 100644
 --- a/src/remake.c
 +++ b/src/remake.c
-@@ -1601,8 +1601,6 @@ library_search (const char *lib, FILE_TIMESTAMP *mtime_ptr)
+@@ -1600,10 +1600,6 @@ library_search (const char *lib, FILE_TIMESTAMP *mtime_ptr)
+ {
    static const char *dirs[] =
      {
- #ifndef _AMIGA
+-#ifndef _AMIGA
 -      "/lib",
 -      "/usr/lib",
- #endif
+-#endif
  #if defined(WINDOWS32) && !defined(LIBDIR)
  /*
+  * This is completely up to the user at product install time. Just define
 -- 
-2.31.1
+2.35.3
 
diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index 183548f5e31b..ac17b4853f73 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     # See https://github.com/NixOS/nixpkgs/issues/51221 for discussion.
     ++ lib.optional stdenv.isDarwin "ac_cv_struct_st_mtim_nsec=no";
 
-  outputs = [ "out" "man" "info" ];
+  outputs = [ "out" "man" "info" "dev" ];
   separateDebugInfo = true;
 
   meta = with lib; {
