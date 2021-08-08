From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.xml-marshaller: add pythonImportsCheck
Date: Sun, 08 Aug 2021 09:47:33 +0000
Message-ID: <133106.patch.90832a038710@nixpkgs.nixlore.dev>
In-Reply-To: <133106@nixpkgs.nixlore.dev>
References: <133106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133106/commits/90832a038710a2d925626a4f5230f5ccbead89c5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xml-marshaller/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xml-marshaller/default.nix b/pkgs/development/python-modules/xml-marshaller/default.nix
index 748b68756208..30300c61045d 100644
--- a/pkgs/development/python-modules/xml-marshaller/default.nix
+++ b/pkgs/development/python-modules/xml-marshaller/default.nix
@@ -10,13 +10,15 @@ buildPythonPackage rec {
   version = "1.0.2";
 
   src = fetchPypi {
-    inherit version;
     pname = "xml_marshaller";
+    inherit version;
     sha256 = "sha256-QvBALLDD8o5nZQ5Z4bembhadK6jcydWKQpJaSmGqqJM=";
   };
 
   propagatedBuildInputs = [ lxml six ];
 
+  pythonImportsCheck = [ "xml_marshaller" ];
+
   meta = with lib; {
     description = "This module allows one to marshal simple Python data types into a custom XML format.";
     homepage = "https://www.python.org/community/sigs/current/xml-sig/";
