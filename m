From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kgalkowski@comscore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] sbclPackages: fixed pzmq
Date: Sun, 13 Nov 2022 23:49:06 +0000
Message-ID: <201101.patch.f59352d0af7e@nixpkgs.nixlore.dev>
In-Reply-To: <201101@nixpkgs.nixlore.dev>
References: <201101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201101/commits/f59352d0af7e008d93ad1cce4ada9e7e6078b0cd
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/import/database/sqlite.lisp | 2 --
 pkgs/development/lisp-modules-new/imported.nix                | 3 ---
 pkgs/development/lisp-modules-new/ql.nix                      | 4 ++++
 3 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lisp-modules-new/import/database/sqlite.lisp b/pkgs/development/lisp-modules-new/import/database/sqlite.lisp
index 0e98783fe017..8ff0f3e1c7d4 100644
--- a/pkgs/development/lisp-modules-new/import/database/sqlite.lisp
+++ b/pkgs/development/lisp-modules-new/import/database/sqlite.lisp
@@ -90,8 +90,6 @@ in {")
    "hu.dwim.zlib"
    ;; Missing libgvc.so native library
    "hu.dwim.graphviz"
-   ;; Missing zmq.h C header
-   "pzmq"
    ))
 
 (defmethod database->nix-expression ((database sqlite-database) outfile)
diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
index fe2a6baf52b4..f09448ab3723 100644
--- a/pkgs/development/lisp-modules-new/imported.nix
+++ b/pkgs/development/lisp-modules-new/imported.nix
@@ -57419,9 +57419,6 @@ in {
     });
     systems = [ "pzmq" ];
     lispLibs = [ (getAttr "cffi" pkgs) (getAttr "cffi-grovel" pkgs) ];
-    meta = {
-      broken = true;
-    };
   };
   pzmq-compat = {
     pname = "pzmq-compat";
diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index cc4593ca64d1..ba229b5e8232 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -148,6 +148,10 @@ let
     cl-readline = pkg: {
       nativeLibs = [ pkgs.readline ];
     };
+    pzmq = pkg: {
+      nativeBuildInputs = [ pkgs.zeromq ];
+      nativeLibs = [ pkgs.zeromq ];
+    };
   };
 
   qlpkgs =
