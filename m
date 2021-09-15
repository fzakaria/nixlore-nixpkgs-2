From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] liba52: don't disable PIC
Date: Wed, 15 Sep 2021 01:54:53 +0000
Message-ID: <137942.patch.70a24553d399@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/70a24553d399df00d23f3390bbbf955af28624ca
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hoping this fixes the test failure on i686, though I haven't tested
it yet.
---
 pkgs/development/libraries/liba52/default.nix | 10 +++----
 .../libraries/liba52/no-disable-pic.patch     | 27 +++++++++++++++++++
 2 files changed, 31 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/liba52/no-disable-pic.patch

diff --git a/pkgs/development/libraries/liba52/default.nix b/pkgs/development/libraries/liba52/default.nix
index 932e2f8ebfe2..ae26fb7a523c 100644
--- a/pkgs/development/libraries/liba52/default.nix
+++ b/pkgs/development/libraries/liba52/default.nix
@@ -16,18 +16,16 @@ stdenv.mkDerivation rec {
     sha256 = "1ynxh4s1pdqjfirdy3j0kcbbl1pfl5sdkq2w91s2npsfh74jsc8x";
   };
 
+  patches = [
+    ./no-disable-pic.patch
+  ];
+
   makeFlags = [
     "AR=${stdenv.cc.targetPrefix}ar"
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  # fails 1 out of 1 tests with "BAD GLOBAL SYMBOLS" on i686
-  # which can also be fixed with
-  # hardeningDisable = lib.optional stdenv.isi686 "pic";
-  # but it's better to disable tests than loose ASLR on i686
-  doCheck = !stdenv.isi686;
-
   meta = with lib; {
     description = "ATSC A/52 stream decoder";
     homepage = "https://code.videolan.org/videolan/liba52";
diff --git a/pkgs/development/libraries/liba52/no-disable-pic.patch b/pkgs/development/libraries/liba52/no-disable-pic.patch
new file mode 100644
index 000000000000..81e5f483f8f5
--- /dev/null
+++ b/pkgs/development/libraries/liba52/no-disable-pic.patch
@@ -0,0 +1,27 @@
+From c04fb7d4a524e54d6e0cc7170ff1486a7c9af7d9 Mon Sep 17 00:00:00 2001
+From: Emily <vcs@emily.moe>
+Date: Tue, 14 Sep 2021 23:16:50 +0100
+Subject: [PATCH] configure.ac: don't disable PIC
+
+Based on https://github.com/videolan/vlc/blob/65dfe0cdc97bbb98ad34a690989636d40f326e32/contrib/src/a52/liba52-pic.patch.
+---
+ configure.ac | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index 935ddec..c4ab49c 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -144,9 +144,6 @@ AC_CHECK_FUNCS([memalign gettimeofday ftime])
+ AC_SUBST([LIBA52_CFLAGS])
+ AC_SUBST([LIBA52_LIBS])
+ 
+-dnl avoid -fPIC when possible
+-AC_LIBTOOL_NON_PIC([LIBA52_CFLAGS="$LIBA52_CFLAGS -prefer-non-pic"])
+-
+ AC_ARG_ENABLE([fixed],
+     [  --enable-fixed          use fixed-point (integer-based) arithmetic])
+ AC_ARG_ENABLE([double],
+-- 
+2.32.0
+
