From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmlschema: fix build
Date: Sun, 05 Feb 2023 06:15:10 +0000
Message-ID: <214691.patch.fdbcd3a79f1e@nixpkgs.nixlore.dev>
In-Reply-To: <214691@nixpkgs.nixlore.dev>
References: <214691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214691/commits/fdbcd3a79f1e348ed32a4d04caafefb722fbb50e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmlschema/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
index cfec72b96835..fad2c3f846f8 100644
--- a/pkgs/development/python-modules/xmlschema/default.nix
+++ b/pkgs/development/python-modules/xmlschema/default.nix
@@ -5,6 +5,7 @@
 , lxml
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -28,8 +29,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     lxml
     pytestCheckHook
+    pythonRelaxDepsHook
   ];
 
+  pythonRelaxDeps = ["elementpath"];
+
   # Ignore broken fixtures, and tests for files which don't exist.
   # For darwin, we need to explicity say we can't reach network
   disabledTests = [
