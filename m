From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.govee-ble: 0.16.0 -> 0.16.1
Date: Thu, 18 Aug 2022 18:20:27 +0000
Message-ID: <187324.patch.67ecac63247e@nixpkgs.nixlore.dev>
In-Reply-To: <187324@nixpkgs.nixlore.dev>
References: <187324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187324/commits/67ecac63247e5c11df3d9777ee3c12d06a4716ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/govee-ble/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/govee-ble/default.nix b/pkgs/development/python-modules/govee-ble/default.nix
index 78d6a06d1787..1f6f11a52f5a 100644
--- a/pkgs/development/python-modules/govee-ble/default.nix
+++ b/pkgs/development/python-modules/govee-ble/default.nix
@@ -1,5 +1,6 @@
 { lib
 , bluetooth-sensor-state-data
+, bluetooth-data-tools
 , buildPythonPackage
 , fetchFromGitHub
 , home-assistant-bluetooth
@@ -11,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "govee-ble";
-  version = "0.16.0";
+  version = "0.16.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -20,7 +21,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-bXJwchOtibIOqobhdXn4zf/+DmYb2lAzHeF6L+f6L6o=";
+    hash = "sha256-bnpUUYn4FbW+8XHIwETXJDwk/1jXizJIaJGqSwUHZWk=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    bluetooth-data-tools
     bluetooth-sensor-state-data
     home-assistant-bluetooth
     sensor-state-data
