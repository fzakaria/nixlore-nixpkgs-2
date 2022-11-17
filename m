From: "Mats" <mats@mats.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.weakrefmethod: init at 1.0.3
Date: Thu, 17 Nov 2022 19:59:15 +0000
Message-ID: <201671.patch.7a6755b91ac3@nixpkgs.nixlore.dev>
In-Reply-To: <201671@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671/commits/7a6755b91ac392a7cc8d1afb9163da77a8fb986b
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weakrefmethod/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/weakrefmethod/default.nix

diff --git a/pkgs/development/python-modules/weakrefmethod/default.nix b/pkgs/development/python-modules/weakrefmethod/default.nix
new file mode 100644
index 000000000000..66c0aef2eb9f
--- /dev/null
+++ b/pkgs/development/python-modules/weakrefmethod/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi, unittest2 }:
+
+buildPythonPackage rec {
+  pname = "weakrefmethod";
+  version = "1.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-N7wfu1V1rPghctTre2/EQS131aHXDf8sH4pFdDAc2mY=";
+  };
+
+  checkInputs = [
+    unittest2
+  ];
+
+  pythonImportsCheck = [ "weakrefmethod" ];
+
+  meta = with lib; {
+    description = "A WeakMethod class for storing bound methods using weak references";
+    homepage = "https://github.com/twang817/weakrefmethod";
+    license = licenses.psfl;
+    maintainers = with maintainers; [ myaats ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f23c6a7fa03..d7c7afc756f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11857,6 +11857,8 @@ self: super: with self; {
 
   wcwidth = callPackage ../development/python-modules/wcwidth { };
 
+  weakrefmethod = callPackage ../development/python-modules/weakrefmethod { };
+
   weasyprint = callPackage ../development/python-modules/weasyprint { };
 
   web3 = callPackage ../development/python-modules/web3 { };
