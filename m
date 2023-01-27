From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyvisa-py: add changelog to meta
Date: Fri, 27 Jan 2023 15:41:48 +0000
Message-ID: <212978.patch.09d13e3407f3@nixpkgs.nixlore.dev>
In-Reply-To: <212978@nixpkgs.nixlore.dev>
References: <212978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212978/commits/09d13e3407f3015c23a65d0df6c97d11e30f09f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvisa-py/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyvisa-py/default.nix b/pkgs/development/python-modules/pyvisa-py/default.nix
index a22a42ec3b3c..bd5b31869cba 100644
--- a/pkgs/development/python-modules/pyvisa-py/default.nix
+++ b/pkgs/development/python-modules/pyvisa-py/default.nix
@@ -7,11 +7,15 @@
 , pyvisa
 , typing-extensions
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyvisa-py";
   version = "0.6.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "pyvisa";
@@ -40,8 +44,9 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "PyVISA backend that implements a large part of the Virtual Instrument Software Architecture in pure Python";
+    description = "Module that implements the Virtual Instrument Software Architecture";
     homepage = "https://github.com/pyvisa/pyvisa-py";
+    changelog = "https://github.com/pyvisa/pyvisa-py/blob/${version}/CHANGES";
     license = licenses.mit;
     maintainers = with maintainers; [ mvnetbiz ];
   };
