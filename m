From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pyjnius: add changelog to meta
Date: Wed, 17 May 2023 06:19:11 +0000
Message-ID: <232358.patch.a98b9e251bf1@nixpkgs.nixlore.dev>
In-Reply-To: <232358@nixpkgs.nixlore.dev>
References: <232358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232358/commits/a98b9e251bf191c4de9a12b0490472779a3dd334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjnius/default.nix            | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
index 786312ae9379..52915a7c4a95 100644
--- a/pkgs/development/python-modules/pyjnius/default.nix
+++ b/pkgs/development/python-modules/pyjnius/default.nix
@@ -1,8 +1,8 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , cython
 , fetchPypi
 , jdk
-, lib
 , six
 }:
 
@@ -14,17 +14,24 @@ buildPythonPackage rec {
     inherit pname version;
     hash = "sha256-ZjRuJk8eIghrh8XINonqvP7xRQrGR2/YVr6kmLLhNz4=";
   };
+
   propagatedBuildInputs = [
     six
   ];
 
-  nativeBuildInputs = [ jdk cython ];
+  nativeBuildInputs = [
+    jdk
+    cython
+  ];
 
-  pythonImportsCheck = [ "jnius" ];
+  pythonImportsCheck = [
+    "jnius"
+  ];
 
   meta = with lib; {
     description = "A Python module to access Java classes as Python classes using the Java Native Interface (JNI)";
     homepage = "https://github.com/kivy/pyjnius";
+    changelog = "https://github.com/kivy/pyjnius/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ ifurther ];
   };
