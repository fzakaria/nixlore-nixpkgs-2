From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] flet-client-flutter: use src as source of truth for python3Packages.flet{,-core}
Date: Mon, 28 Aug 2023 02:08:22 +0000
Message-ID: <251877.patch.8871d92a961b@nixpkgs.nixlore.dev>
In-Reply-To: <251877@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877/commits/8871d92a961baaa257653e7d1b5d06a6899cee69
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/misc/flet-client-flutter/default.nix |  9 +++------
 pkgs/development/python-modules/flet-core/default.nix  | 10 ++++------
 pkgs/development/python-modules/flet/default.nix       |  8 +++-----
 3 files changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/flet-client-flutter/default.nix b/pkgs/applications/misc/flet-client-flutter/default.nix
index 6fd31c7edf83e..efcea57459a40 100644
--- a/pkgs/applications/misc/flet-client-flutter/default.nix
+++ b/pkgs/applications/misc/flet-client-flutter/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchFromGitHub
 , pkg-config
-, python3Packages
 , flutter
 , gst_all_1
 , libunwind
@@ -11,18 +10,16 @@
 
 flutter.buildFlutterApplication rec {
   pname = "flet-client-flutter";
-  inherit (python3Packages.flet) version;
+  version = "0.7.4";
 
-  sourceRoot = "source/client"; # the flutter code is not on the root of the repo
 
   src = fetchFromGitHub {
     owner = "flet-dev";
     repo = "flet";
     rev = "v${version}";
-    hash = { # avoid stale hashes after a update
-      "0.7.4" = "sha256-HUT3+Pvys3VI5oHnCTe2JTUyusq8t2890cj2pbf3e6s=";
-    }.${version} or "sha256:${lib.fakeSha256}";
+    hash = "sha256-HUT3+Pvys3VI5oHnCTe2JTUyusq8t2890cj2pbf3e6s=";
   };
+  sourceRoot = "source/client";
 
   depsListFile = ./deps.json;
   vendorHash = "sha256-bDH5Bfr1MkNo8ze1D4RAXfMlCklGnsv9bR+1uSnb2Nw=";
diff --git a/pkgs/development/python-modules/flet-core/default.nix b/pkgs/development/python-modules/flet-core/default.nix
index 1f5bf5e7b2753..fdcd9fb924ac0 100644
--- a/pkgs/development/python-modules/flet-core/default.nix
+++ b/pkgs/development/python-modules/flet-core/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 
 # build-system
 , poetry-core
@@ -8,6 +7,8 @@
 # propagates
 , typing-extensions
 , repath
+
+, flet-client-flutter
 }:
 
 buildPythonPackage rec {
@@ -15,11 +16,8 @@ buildPythonPackage rec {
   version = "0.7.4";
   format = "pyproject";
 
-  src = fetchPypi {
-    pname = "flet_core";
-    inherit version;
-    hash = "sha256-8WG7odYiGrew4GwD+MUuzQPmDn7V/GmocBproqsbCNw=";
-  };
+  inherit (flet-client-flutter) src;
+  sourceRoot = "source/sdk/python/packages/flet-core";
 
   nativeBuildInputs = [
     poetry-core
diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index 7d39fcf01ad7b..bb89e1b9f72be 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 
 # build-system
 , poetry-core
@@ -15,6 +14,7 @@
 , websocket-client
 , websockets
 
+, flet-client-flutter
 }:
 
 buildPythonPackage rec {
@@ -22,10 +22,8 @@ buildPythonPackage rec {
   version = "0.7.4";
   format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vFPjN+5wIygtP035odAOSdF9PQe6eXz6CJ9Q0d8ScFo=";
-  };
+  inherit (flet-client-flutter) src;
+  sourceRoot = "source/sdk/python/packages/flet";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
