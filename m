From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.databricks-cli: add changelog to meta
Date: Sat, 10 Dec 2022 23:50:52 +0000
Message-ID: <205570.patch.23dfe1a2320f@nixpkgs.nixlore.dev>
In-Reply-To: <205570@nixpkgs.nixlore.dev>
References: <205570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205570/commits/23dfe1a2320f8327cea3bc3ee03cb2c3b5afb270
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/databricks-cli/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix
index 2cf50bd5c89d..bc675c7633eb 100644
--- a/pkgs/development/python-modules/databricks-cli/default.nix
+++ b/pkgs/development/python-modules/databricks-cli/default.nix
@@ -1,4 +1,6 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib
+, buildPythonPackage
+, fetchPypi
 , click
 , oauthlib
 , requests
@@ -14,7 +16,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-vAxN0ILwM8tteXjKyspSYWmO/jpMcPUvmHYsONuSXOA=";
+    hash = "sha256-vAxN0ILwM8tteXjKyspSYWmO/jpMcPUvmHYsONuSXOA=";
   };
 
   checkInputs = [
@@ -37,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/databricks/databricks-cli";
     description = "A command line interface for Databricks";
+    changelog = "https://github.com/databricks/databricks-cli/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ tbenst ];
   };
