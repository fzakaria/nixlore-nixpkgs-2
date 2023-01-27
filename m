From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esphome: Use proper dashboard version in update script
Date: Fri, 27 Jan 2023 01:45:56 +0000
Message-ID: <212874.patch.b15f2af95e3f@nixpkgs.nixlore.dev>
In-Reply-To: <212874@nixpkgs.nixlore.dev>
References: <212874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212874/commits/b15f2af95e3f41b4a62da674f8e0ebc0fa459789
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reduce faulty with scoping and use proper callPackage.
---
 pkgs/tools/misc/esphome/default.nix |  9 +++++----
 pkgs/tools/misc/esphome/update.nix  | 17 ++++++++++++++---
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index 6b891dcf3750..32494bbfa46b 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -1,4 +1,5 @@
 { lib
+, callPackage
 , python3
 , fetchFromGitHub
 , platformio
@@ -13,7 +14,7 @@ let
     };
   };
 in
-with python.pkgs; buildPythonApplication rec {
+python.pkgs.buildPythonApplication rec {
   pname = "esphome";
   version = "2022.12.4";
   format = "setuptools";
@@ -42,7 +43,7 @@ with python.pkgs; buildPythonApplication rec {
   # They have validation functions like:
   # - validate_cryptography_installed
   # - validate_pillow_installed
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python.pkgs; [
     aioesphomeapi
     click
     colorama
@@ -71,7 +72,7 @@ with python.pkgs; buildPythonApplication rec {
     "--set ESPHOME_USE_SUBPROCESS ''"
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = with python.pkgs; [
     hypothesis
     mock
     pytest-asyncio
@@ -92,7 +93,7 @@ with python.pkgs; buildPythonApplication rec {
   '';
 
   passthru = {
-    dashboard = esphome-dashboard;
+    dashboard = python.pkgs.esphome-dashboard;
     updateScript = callPackage ./update.nix {};
   };
 
diff --git a/pkgs/tools/misc/esphome/update.nix b/pkgs/tools/misc/esphome/update.nix
index ea4137662054..6b05162f3955 100644
--- a/pkgs/tools/misc/esphome/update.nix
+++ b/pkgs/tools/misc/esphome/update.nix
@@ -1,12 +1,23 @@
 { writeShellScript
 , lib
+, curl
+, jq
 , git
+, gnugrep
+, gnused
 , nix-update
 }:
 
 writeShellScript "update-esphome" ''
-  PATH=${lib.makeBinPath [ git nix-update ]}
+  PATH=${lib.makeBinPath [ curl gnugrep gnused jq git nix-update ]}
 
-  nix-update esphome.dashboard
-  nix-update esphome
+  LATEST=$(curl https://api.github.com/repos/esphome/esphome/releases/latest | jq -r '.name')
+  echo "Latest version: $LATEST"
+
+  DASHBOARD_VERSION=$(curl https://raw.githubusercontent.com/esphome/esphome/$LATEST/requirements.txt | \
+    grep "esphome-dashboard==" | sed "s/.*=//")
+  echo "Dashboard version: $DASHBOARD_VERSION"
+
+  nix-update esphome.dashboard --version $DASHBOARD_VERSION
+  nix-update esphome --version $LATEST
 ''
