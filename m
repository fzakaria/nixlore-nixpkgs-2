From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Extend the environment to support Magicl
Date: Thu, 18 Nov 2021 19:43:44 +0000
Message-ID: <146527.patch.7898f76ba3ed@nixpkgs.nixlore.dev>
In-Reply-To: <146527@nixpkgs.nixlore.dev>
References: <146527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146527/commits/7898f76ba3edd6efea24f4d04356980824d39dfb
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules/quicklisp-to-nix-overrides.nix        | 10 ++++++++++
 pkgs/development/lisp-modules/shell.nix                |  4 +++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
index cae3b153faaf..c33ade606030 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
@@ -305,6 +305,16 @@ $out/lib/common-lisp/query-fs"
   magicl = x: {
     parasites = [ "magicl/core" "magicl/ext" "magicl/ext-blas" "magicl/ext-lapack" "magicl/ext-expokit" ];
     propagatedBuildInputs = [ pkgs.gfortran pkgs.openblas pkgs.libffi ];
+    overrides = y: (x.overrides y) // {
+      postPatch = ''
+        # Fix relative path of Fortran output
+        patch -p1 < ${
+          pkgs.fetchurl {
+            url = "https://github.com/quil-lang/magicl/commit/fd9aebbb3b1c60562174cca14a00d6348b4079e0.diff";
+            sha256 = "0cwp2a8h2b0fq1wwcdkvis7w0brdgl1rwmy2vfcjwfv9w7avwg6j";
+          }}
+      '';
+    };
   };
   uax-15 = x: {
     overrides = y: (x.overrides y) // {
diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
index dcec6db8edd3..0f00095d47b5 100644
--- a/pkgs/development/lisp-modules/shell.nix
+++ b/pkgs/development/lisp-modules/shell.nix
@@ -5,7 +5,8 @@ self = rec {
   name = "ql-to-nix";
   env = buildEnv { name = name; paths = buildInputs; };
   buildInputs = [
-    gcc stdenv
+    gfortran stdenv
+    pkg-config libffi
     openssl fuse libuv libmysqlclient libfixposix libev sqlite
     freetds
     lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info
@@ -22,6 +23,7 @@ self = rec {
       gobject-introspection
       gtk3
       libev
+      libffi
       libfixposix
       libmysqlclient
       libuv
