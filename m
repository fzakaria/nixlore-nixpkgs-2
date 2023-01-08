From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] make-bootstrap-tools: take coreutilsMinimal, cpio from pkgs
Date: Sun, 08 Jan 2023 00:58:26 +0000
Message-ID: <209601.patch.8d0d8e7297bc@nixpkgs.nixlore.dev>
In-Reply-To: <209601@nixpkgs.nixlore.dev>
References: <209601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209601/commits/8d0d8e7297bc0237b8cd10d3fc20b68c5b6359c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 14 +++++---------
 pkgs/top-level/all-packages.nix            |  7 +++++++
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index ef8e525ff3e0..4f9d65e8f118 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -14,20 +14,16 @@
     '';
   }}/bin/busybox"
 , bootGCC ? pkgs.gcc.cc.override { enableLTO = false; }
+, nukeReferences ? pkgs.buildPackages.nukeReferences
+, cpio ? pkgs.buildPackages.cpio
+, rebootstrap ? false
 }:
 
 let
   libc = pkgs.stdenv.cc.libc;
 in with pkgs; rec {
 
-
-  coreutilsMinimal = coreutils.override (args: {
-    # We want coreutils without ACL/attr support.
-    aclSupport = false;
-    attrSupport = false;
-    # Our tooling currently can't handle scripts in bin/, only ELFs and symlinks.
-    singleBinary = "symlinks";
-  });
+  inherit (pkgs) coreutilsMinimal;
 
   tarMinimal = gnutar.override { acl = null; };
 
@@ -50,7 +46,7 @@ in with pkgs; rec {
         schedulingPriority = 200;
       };
 
-      nativeBuildInputs = [ buildPackages.nukeReferences buildPackages.cpio ];
+      nativeBuildInputs = [ nukeReferences cpio ];
 
       buildCommand = ''
         set -x
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c49af2dfcb39..b4f0ce16e292 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6139,6 +6139,13 @@ with pkgs;
   coreutils =  callPackage ../tools/misc/coreutils { };
   coreutils-full = coreutils.override { minimal = false; };
   coreutils-prefixed = coreutils.override { withPrefix = true; singleBinary = false; };
+  coreutilsMinimal = callPackage ../tools/misc/coreutils {  # this is for the bootstrapFiles
+    # We want coreutils without ACL/attr support.
+    aclSupport = false;
+    attrSupport = false;
+    # Our tooling currently can't handle scripts in bin/, only ELFs and symlinks.
+    singleBinary = "symlinks";
+  };
 
   corkscrew = callPackage ../tools/networking/corkscrew { };
 
