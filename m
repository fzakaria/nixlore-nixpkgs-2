From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cproto: use patch file extension
Date: Thu, 06 Aug 2020 01:19:27 +0000
Message-ID: <94762.patch.abf35e55f3f7@nixpkgs.nixlore.dev>
In-Reply-To: <94762@nixpkgs.nixlore.dev>
References: <94762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94762/commits/abf35e55f3f78047e58cc3ebd5414b8c136cc0e0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/cproto/cproto.patch | 11 +++++++++++
 pkgs/development/tools/misc/cproto/cproto_patch | 11 -----------
 pkgs/development/tools/misc/cproto/default.nix  |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/tools/misc/cproto/cproto.patch
 delete mode 100644 pkgs/development/tools/misc/cproto/cproto_patch

diff --git a/pkgs/development/tools/misc/cproto/cproto.patch b/pkgs/development/tools/misc/cproto/cproto.patch
new file mode 100644
index 000000000000..3743fef977b0
--- /dev/null
+++ b/pkgs/development/tools/misc/cproto/cproto.patch
@@ -0,0 +1,11 @@
+diff -Naur cproto-4.6-old/cproto.h cproto-4.6/cproto.h
+--- cproto-4.6-old/cproto.h	1998-01-18 19:49:16.000000000 -0500
++++ cproto-4.6/cproto.h	2004-03-14 00:02:32.148070032 -0500
+@@ -117,6 +117,7 @@
+     Declarator *declarator;
+     DeclaratorList decl_list;
+ } YYSTYPE;
++#define YYSTYPE_IS_DECLARED 1
+ 
+ /* Prototype styles */
+ #if OPT_LINTLIBRARY
diff --git a/pkgs/development/tools/misc/cproto/cproto_patch b/pkgs/development/tools/misc/cproto/cproto_patch
deleted file mode 100644
index 3743fef977b0..000000000000
--- a/pkgs/development/tools/misc/cproto/cproto_patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -Naur cproto-4.6-old/cproto.h cproto-4.6/cproto.h
---- cproto-4.6-old/cproto.h	1998-01-18 19:49:16.000000000 -0500
-+++ cproto-4.6/cproto.h	2004-03-14 00:02:32.148070032 -0500
-@@ -117,6 +117,7 @@
-     Declarator *declarator;
-     DeclaratorList decl_list;
- } YYSTYPE;
-+#define YYSTYPE_IS_DECLARED 1
- 
- /* Prototype styles */
- #if OPT_LINTLIBRARY
diff --git a/pkgs/development/tools/misc/cproto/default.nix b/pkgs/development/tools/misc/cproto/default.nix
index 0b9321bc029d..ef0e2cab7771 100644
--- a/pkgs/development/tools/misc/cproto/default.nix
+++ b/pkgs/development/tools/misc/cproto/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   # patch made by Joe Khoobyar copied from gentoo bugs
-  patches = ./cproto_patch;
+  patches = [ ./cproto.patch ];
 
   nativeBuildInputs = [ flex bison ];
 
