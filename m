From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.et_xmlfile: add pythonImportsCheck
Date: Sun, 09 Apr 2023 08:03:33 +0000
Message-ID: <225384.patch.99a7b13af8e2@nixpkgs.nixlore.dev>
In-Reply-To: <225384@nixpkgs.nixlore.dev>
References: <225384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225384/commits/99a7b13af8e2585a441316ac746824087a2a0a02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/et_xmlfile/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/et_xmlfile/default.nix b/pkgs/development/python-modules/et_xmlfile/default.nix
index 9e3416540f75..5d4b5e2ec61d 100644
--- a/pkgs/development/python-modules/et_xmlfile/default.nix
+++ b/pkgs/development/python-modules/et_xmlfile/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage rec {
     py.test $out
   '';
 
+  pythonImportsCheck = [
+    "et_xmlfile"
+  ];
+
   meta = with lib; {
     description = "An implementation of lxml.xmlfile for the standard library";
     longDescription = ''
