From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gama: add passthru.tests.run
Date: Tue, 10 Oct 2023 06:14:07 +0000
Message-ID: <260146.patch.a16397ca1d61@nixpkgs.nixlore.dev>
In-Reply-To: <260146@nixpkgs.nixlore.dev>
References: <260146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260146/commits/a16397ca1d6137b757ec9987fb6581925a13385f
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/ga/gama/example.yaml | 49 +++++++++++++++++++++++++++++++
 pkgs/by-name/ga/gama/package.nix  | 20 ++++++++++---
 pkgs/by-name/ga/gama/result.yaml  | 10 +++++++
 3 files changed, 75 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ga/gama/example.yaml
 create mode 100644 pkgs/by-name/ga/gama/result.yaml

diff --git a/pkgs/by-name/ga/gama/example.yaml b/pkgs/by-name/ga/gama/example.yaml
new file mode 100644
index 000000000000..14f1a3bc55a9
--- /dev/null
+++ b/pkgs/by-name/ga/gama/example.yaml
@@ -0,0 +1,49 @@
+defaults:
+  sigma-apr : 5
+  conf-pr:    0.95
+
+description: >-
+  Example: a simple network
+
+points:
+  - id:  1783
+    y:   453500.000
+    x:   104500.000
+    adj: xy
+
+  - id:  2044
+    y:   461000.000
+    x:   101000.000
+    fix: xy
+
+observations:
+  - from: 1783
+    obs:
+      - type:  direction
+        to:    776
+        val:   29.51661
+        stdev: 2.0
+
+      - type:  direction
+        to:    351
+        val:   94.22790
+        stdev: 2.0
+
+  - from: 351
+    obs:
+      - type:  direction
+        to:    2044
+        val:   170.48370
+        stdev: 2.0
+
+      - type:  distance
+        to:    1783
+        val:   5522.668
+        stdev: 10.0
+
+  - from: 462
+    obs:
+      - type:  direction
+        to:    2505
+        val:   299.99973
+        stdev: 2.0
diff --git a/pkgs/by-name/ga/gama/package.nix b/pkgs/by-name/ga/gama/package.nix
index adcb5a9d20e8..f8c6637088c8 100644
--- a/pkgs/by-name/ga/gama/package.nix
+++ b/pkgs/by-name/ga/gama/package.nix
@@ -7,13 +7,17 @@
   zip,
   octave,
   libxml2,
+
+  # passthru.tests.run
+  runCommand,
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs:  {
   pname = "gama";
   version = "2.26";
 
   src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    url = with finalAttrs; "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
     hash = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";
   };
 
@@ -24,6 +28,14 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = [octave libxml2];
   doCheck = true;
 
+  passthru.tests.run = runCommand "gama-test-run" {
+    local = ./.;
+    nativeBuildInputs = [finalAttrs.finalPackage];
+  } ''
+    diff -U3 --color=auto <(gama-local $local/example.yaml) <(cat $local/result.yaml);
+    touch $out;
+  '';
+
   meta = with lib; {
     description = "Tools for adjustment of geodetic networks";
     longDescription = ''
@@ -44,7 +56,7 @@ stdenv.mkDerivation rec {
       for observed 3D vectors, distances and coordinates.
     '';
     homepage = "https://www.gnu.org/software/gama/";
-    downloadPage = "https://mirrors.dotsrc.org/gnu/${pname}/${pname}-${version}.tar.gz";
+    downloadPage = with finalAttrs; "https://mirrors.dotsrc.org/gnu/${pname}/${pname}-${version}.tar.gz";
     changelog = "https://git.savannah.gnu.org/cgit/gama.git/tree/NEWS";
     # See https://git.savannah.gnu.org/cgit/gama.git/tree/ChangeLog for code
     # changes
@@ -53,4 +65,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [cafkafk];
     platforms = platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/ga/gama/result.yaml b/pkgs/by-name/ga/gama/result.yaml
new file mode 100644
index 000000000000..4abe632e3e7e
--- /dev/null
+++ b/pkgs/by-name/ga/gama/result.yaml
@@ -0,0 +1,10 @@
+<?xml version="1.0"?>
+<gama-local-adjustment xmlns="http://www.gnu.org/software/gama/gama-local-adjustment">
+
+<error category="gamaLocalParserError">
+<description>GNU Gama - error on reading XML input configuration file!</description>
+<description>syntax error</description>
+<lineNumber>1</lineNumber>
+</error>
+
+</gama-local-adjustment>
