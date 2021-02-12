From: "Johannes Rosenberger" <johannes@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lice: 0.4 -> 0.6
Date: Fri, 12 Feb 2021 12:18:12 +0000
Message-ID: <112895.patch.b20eaf663e44@nixpkgs.nixlore.dev>
In-Reply-To: <112895@nixpkgs.nixlore.dev>
References: <112895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112895/commits/b20eaf663e44a2cc0b351d0e94396c8bda1e5680
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credits to @mat8913 (https://github.com/NixOS/nixpkgs/issues/75521#issuecomment-566013855).
---
 pkgs/tools/misc/lice/default.nix | 22 ++++++++++++----------
 pkgs/top-level/all-packages.nix  |  2 +-
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
index 3322196d6ed5..63f3bfd33adc 100644
--- a/pkgs/tools/misc/lice/default.nix
+++ b/pkgs/tools/misc/lice/default.nix
@@ -1,18 +1,20 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, buildPythonPackage, fetchPypi , setuptools, pytestCheckHook }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
 
-  version = "0.4";
-  name = "lice-${version}";
+  pname = "lice";
+  version = "0.6";
 
-  src = fetchFromGitHub {
-    owner = "licenses";
-    repo = "lice";
-    rev = version;
-    sha256 = "0yxf70fi8ds3hmwjply2815k466r99k8n22r0ppfhwjvp3rn60qx";
-    fetchSubmodules = true;
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0skyyirbidknfdzdvsjga8zb4ar6xpd5ilvz11dfm2a9yxh3d59d";
   };
 
+  propagatedBuildInputs = [ setuptools ];
+
+  checkInputs = [ pytestCheckHook ];
+
+
   meta = with lib; {
     description = "Print license based on selection and user options";
     homepage = "https://github.com/licenses/lice";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 066d57526a5a..1444d2c71fb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29032,7 +29032,7 @@ in
 
   lkproof = callPackage ../tools/typesetting/tex/lkproof { };
 
-  lice = callPackage ../tools/misc/lice {};
+  lice = python3Packages.callPackage ../tools/misc/lice {};
 
   m33-linux = callPackage ../misc/drivers/m33-linux { };
 
