From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] duckdb: 0.8.1 -> 0.9.0
Date: Tue, 26 Sep 2023 13:52:32 +0000
Message-ID: <257452.patch.a3fa44cd5683@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452/commits/a3fa44cd5683817704235b32a8312c6737cfe26c
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix      | 4 ++--
 pkgs/development/python-modules/duckdb/default.nix | 6 ++++++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index f02dacb95034..28f287b945e4 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "duckdb";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-LEv9yURkYvONObTbIA4CS+umwCRMH8gRQaDtzbCzID4=";
+    hash = "sha256-EKvDH7RwOC4Gu/lturrfnGpzXnJ9azIwAFeuVoa6L/Y=";
   };
 
   patches = [ ./version.patch ];
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index f582ae9c3fdf..8989bd5d46c1 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , duckdb
+, fsspec
 , google-cloud-storage
 , numpy
 , pandas
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     google-cloud-storage
     psutil
     pytestCheckHook
+    fsspec
   ];
 
   disabledTests = [
@@ -55,6 +57,10 @@ buildPythonPackage rec {
     export HOME="$(mktemp -d)"
   '';
 
+  setupPyBuildFlags = [
+    "--inplace"
+  ];
+
   pythonImportsCheck = [
     "duckdb"
   ];
