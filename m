From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.fritzconnection: add optional-dependencies
Date: Tue, 22 Aug 2023 06:17:23 +0000
Message-ID: <250683.patch.30436d55b8ec@nixpkgs.nixlore.dev>
In-Reply-To: <250683@nixpkgs.nixlore.dev>
References: <250683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250683/commits/30436d55b8ec8ae4c93658ad72d5517ace42f692
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fritzconnection/default.nix           | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index 1f359dfdf7c34..fb45e5ad040e4 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , pytestCheckHook
 , requests
+, segno
 }:
 
 buildPythonPackage rec {
@@ -11,7 +12,7 @@ buildPythonPackage rec {
   version = "1.12.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "kbr";
@@ -24,6 +25,12 @@ buildPythonPackage rec {
     requests
   ];
 
+  passthru.optional-dependencies = {
+    qr = [
+      segno
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
