From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.qrcode: propagate setuptools
Date: Tue, 16 May 2023 19:01:32 +0000
Message-ID: <232285.patch.eefbea9557f2@nixpkgs.nixlore.dev>
In-Reply-To: <232285@nixpkgs.nixlore.dev>
References: <232285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232285/commits/eefbea9557f23bbe16027d7b0fe5f82d62e6ef29
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The console script imports pkg_resources at runtime.

Also add a test, that calls the executable and verifies the version.
---
 pkgs/development/python-modules/qrcode/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index 57aec55c4637..43379422263d 100644
--- a/pkgs/development/python-modules/qrcode/default.nix
+++ b/pkgs/development/python-modules/qrcode/default.nix
@@ -7,6 +7,8 @@
 , typing-extensions
 , mock
 , pytestCheckHook
+, testers
+, qrcode
 }:
 
 buildPythonPackage rec {
@@ -26,6 +28,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     typing-extensions
     pypng
+    # imports pkg_resouces in console_scripts.py
+    setuptools
   ];
 
   passthru.optional-dependencies.pil = [
@@ -37,6 +41,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ passthru.optional-dependencies.pil;
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = qrcode;
+      command = "qr --version";
+    };
+  };
+
   meta = with lib; {
     description = "Python QR Code image generator";
     homepage = "https://github.com/lincolnloop/python-qrcode";
