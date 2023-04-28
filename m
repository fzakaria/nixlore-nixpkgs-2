From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serf: patch for openssl_3
Date: Fri, 28 Apr 2023 12:33:25 +0000
Message-ID: <228729.patch.4f1ba7a97037@nixpkgs.nixlore.dev>
In-Reply-To: <228729@nixpkgs.nixlore.dev>
References: <228729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228729/commits/4f1ba7a97037bd2999caaccda1e094b87c42ecef
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also affects subversion
---
 pkgs/development/libraries/serf/default.nix | 16 ++++++++++++++--
 pkgs/top-level/all-packages.nix             |  6 +-----
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/serf/default.nix b/pkgs/development/libraries/serf/default.nix
index 4f00e057e3c6..2d46e6f5e0e4 100644
--- a/pkgs/development/libraries/serf/default.nix
+++ b/pkgs/development/libraries/serf/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, apr, scons, openssl, aprutil, zlib, libkrb5
-, pkg-config, libiconv }:
+, pkg-config, libiconv
+, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "serf";
@@ -14,7 +15,18 @@ stdenv.mkDerivation rec {
   buildInputs = [ apr openssl aprutil zlib libiconv ]
     ++ lib.optional (!stdenv.isCygwin) libkrb5;
 
-  patches = [ ./scons.patch ];
+  patches = [
+    ./scons.patch
+    # https://issues.apache.org/jira/projects/SERF/issues/SERF-198
+    (fetchpatch {
+      url = "https://issues.apache.org/jira/secure/attachment/13019945/serf.patch";
+      hash = "sha256-3djDGG30R/gq74KJL8OJ/upMh1zDpqtwGylRzN0lXpY=";
+    })
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/libserf/raw/rawhide/f/libserf-1.3.9-errgetfunc.patch";
+      hash = "sha256-FQJvXOIZ0iItvbbcu4kR88j74M7fOi7C/0NN3o1/ub4=";
+    })
+  ];
 
   prefixKey = "PREFIX=";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24f27bea1bcf..6bb3b698e285 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23647,10 +23647,7 @@ with pkgs;
 
   serd = callPackage ../development/libraries/serd { };
 
-  serf = callPackage ../development/libraries/serf {
-    openssl = openssl_1_1;
-    aprutil = aprutil.override { openssl = openssl_1_1; };
-  };
+  serf = callPackage ../development/libraries/serf { };
 
   sfsexp = callPackage ../development/libraries/sfsexp { };
 
@@ -33964,7 +33961,6 @@ with pkgs;
     sublime-merge-dev;
 
   inherit (callPackages ../applications/version-management/subversion {
-    openssl = openssl_1_1;
     sasl = cyrus_sasl;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   }) subversion;
