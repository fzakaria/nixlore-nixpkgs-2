From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] asdcplib-carl, leqm-nrt, libcxml, libdcp, libsub: add dcpomatic to the tests to make sure it continues to build under any changes
Date: Fri, 05 Nov 2021 00:58:17 +0000
Message-ID: <144680.patch.a22842e7334c@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/a22842e7334ce93c1e3611961ae0a0e1a2f865de
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/asdcplib-carl/default.nix | 6 ++++++
 pkgs/development/libraries/leqm-nrt/default.nix      | 6 ++++++
 pkgs/development/libraries/libcxml/default.nix       | 6 ++++++
 pkgs/development/libraries/libdcp/default.nix        | 6 ++++++
 pkgs/development/libraries/libsub/default.nix        | 6 ++++++
 5 files changed, 30 insertions(+)

diff --git a/pkgs/development/libraries/asdcplib-carl/default.nix b/pkgs/development/libraries/asdcplib-carl/default.nix
index 4e05fdadde42..889899c2ebb0 100644
--- a/pkgs/development/libraries/asdcplib-carl/default.nix
+++ b/pkgs/development/libraries/asdcplib-carl/default.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , openssl
 , boost
+, dcpomatic
 }:
 
 stdenv.mkDerivation rec {
@@ -39,6 +40,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  passthru.tests = {
+    # Changes to asdcplib should basically always ensure dcpomatic continues to build.
+    inherit dcpomatic;
+  };
+
   meta = with lib; {
     description = "Open-source implementation of SMPTE and MXF Interop format";
     homepage = "https://carlh.net/asdcplib";
diff --git a/pkgs/development/libraries/leqm-nrt/default.nix b/pkgs/development/libraries/leqm-nrt/default.nix
index a5b2dad22f2b..ab9d3ae1d22c 100644
--- a/pkgs/development/libraries/leqm-nrt/default.nix
+++ b/pkgs/development/libraries/leqm-nrt/default.nix
@@ -4,6 +4,7 @@
 , wafHook
 , python3
 , pkg-config
+, dcpomatic
 , ffmpeg
 , libsndfile
 }:
@@ -36,6 +37,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  passthru.tests = {
+    # Changes to leqm-nrt should basically always ensure dcpomatic continues to build.
+    inherit dcpomatic;
+  };
+
   meta = with lib; {
     description = "Implementation of Leq(M) measurement";
     homepage = "https://github.com/lucat/leqm-nrt";
diff --git a/pkgs/development/libraries/libcxml/default.nix b/pkgs/development/libraries/libcxml/default.nix
index f549551ed153..db7b1c5a9c0a 100644
--- a/pkgs/development/libraries/libcxml/default.nix
+++ b/pkgs/development/libraries/libcxml/default.nix
@@ -8,6 +8,7 @@
 , boost
 , libxmlxx
 , glibmm
+, dcpomatic
 }:
 
 stdenv.mkDerivation rec {
@@ -50,6 +51,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  passthru.tests = {
+    # Changes to libcxml should basically always ensure dcpomatic continues to build.
+    inherit dcpomatic;
+  };
+
   meta = with lib; {
     description = "A slightly tidier C++ API for parsing XML.";
     homepage = "https://carlh.net/libcxml";
diff --git a/pkgs/development/libraries/libdcp/default.nix b/pkgs/development/libraries/libdcp/default.nix
index 832e5f6ae27e..4d33dd64530a 100644
--- a/pkgs/development/libraries/libdcp/default.nix
+++ b/pkgs/development/libraries/libdcp/default.nix
@@ -19,6 +19,7 @@
 , libtool
 , libsigcxx
 , llvmPackages
+, dcpomatic
 }:
 
 let
@@ -83,6 +84,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  passthru.tests = {
+    # Changes to libdcp should basically always ensure dcpomatic continues to build.
+    inherit dcpomatic;
+  };
+
   meta = with lib; {
     description = "Library to read and write Digital Cinema Packages using JPEG2000 and PCM data, including KDMs";
     homepage = "https://carlh.net/libdcp";
diff --git a/pkgs/development/libraries/libsub/default.nix b/pkgs/development/libraries/libsub/default.nix
index afce808ed161..03b19d2147f5 100644
--- a/pkgs/development/libraries/libsub/default.nix
+++ b/pkgs/development/libraries/libsub/default.nix
@@ -9,6 +9,7 @@
 , libdcp
 , libcxml
 , libtool
+, dcpomatic
 }:
 
 stdenv.mkDerivation rec {
@@ -42,6 +43,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  passthru.tests = {
+    # Changes to libsub should basically always ensure dcpomatic continues to build.
+    inherit dcpomatic;
+  };
+
   meta = with lib; {
     description = "Library to read and write subtitles in STL/SubRip/DCP/SSA format";
     homepage = "https://carlh.net/libsub";
