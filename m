From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] liba52: patch out strange always_inline hack
Date: Wed, 15 Sep 2021 01:54:54 +0000
Message-ID: <137942.patch.c9a649da9657@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/c9a649da9657283132b447d52afd47b6ed71ba9a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on aarch64-darwin.
---
 pkgs/development/libraries/liba52/default.nix |  1 +
 .../libraries/liba52/no-always-inline.patch   | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/liba52/no-always-inline.patch

diff --git a/pkgs/development/libraries/liba52/default.nix b/pkgs/development/libraries/liba52/default.nix
index ae26fb7a523c..43a25d6b774d 100644
--- a/pkgs/development/libraries/liba52/default.nix
+++ b/pkgs/development/libraries/liba52/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./no-disable-pic.patch
+    ./no-always-inline.patch
   ];
 
   makeFlags = [
diff --git a/pkgs/development/libraries/liba52/no-always-inline.patch b/pkgs/development/libraries/liba52/no-always-inline.patch
new file mode 100644
index 000000000000..e58f91bcb0f6
--- /dev/null
+++ b/pkgs/development/libraries/liba52/no-always-inline.patch
@@ -0,0 +1,28 @@
+From 9ac22dc4ff363ddd556015624d258eeca1c1e24c Mon Sep 17 00:00:00 2001
+From: Emily <vcs@emily.moe>
+Date: Tue, 14 Sep 2021 23:25:35 +0100
+Subject: [PATCH] configure.ac: don't use AC_C_ALWAYS_INLINE
+
+This causes `inline` to be interpreted as `__attribute__
+((__always_inline__))`, which breaks macOS system headers.
+
+Based on https://github.com/videolan/vlc/blob/c61b24a704d7d63bd1576406e7289c200b0dfeda/contrib/src/a52/liba52-inline.patch.
+---
+ configure.ac | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/configure.ac b/configure.ac
+index c4ab49c..c9f8e3e 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -130,7 +130,6 @@ AC_CHECK_GENERATE_INTTYPES([include])
+ 
+ dnl Checks for typedefs, structures, and compiler characteristics.
+ AC_C_CONST
+-AC_C_ALWAYS_INLINE
+ AC_C_RESTRICT
+ AC_C_BUILTIN_EXPECT
+ AC_C_BIGENDIAN
+-- 
+2.32.0
+
