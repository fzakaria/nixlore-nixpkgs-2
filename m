From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lispPackages_new.cl-freetype2: Fix freetype native dependency
Date: Mon, 10 Oct 2022 15:26:28 +0000
Message-ID: <195378.patch.80a7b59be08f@nixpkgs.nixlore.dev>
In-Reply-To: <195378@nixpkgs.nixlore.dev>
References: <195378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195378/commits/80a7b59be08f83244ed28bd56c85c1f7318045f7
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add freetype native library as a build dependency.

Patch Lisp cffi-grovel code to detect the correct include path using
pkg-config (if available) because the hard-coded defaults don't work
with Nix.

This change is submitted to upstream:

    https://github.com/rpav/cl-freetype2/pull/14
---
 pkgs/development/lisp-modules-new/ql.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 8e06ef75a1f6..1af13a3a2ea3 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -127,6 +127,15 @@ let
       nativeLibs = [ libfixposix ];
       systems = [ "iolib" "iolib/os" "iolib/pathnames" ];
     };
+    cl-freetype2 = pkg: {
+      nativeBuildInputs = [ pkg-config freetype.dev ];
+      nativeLibs = [ freetype ];
+      patches = [
+        (fetchurl {
+          url = https://github.com/nuddyco/cl-freetype2/commit/a07e6ed4ebcc4d5bd53af0384d8805958d2ff537.patch;
+          sha256 = "19w0gb2zgmrpx069nfm7xzbysvmkyg5ml8a0jja3iksj4zr9l7k1";
+        }) ];
+    };
   };
 
   qlpkgs =
