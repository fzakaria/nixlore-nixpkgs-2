From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.icnsutil: add pythonImportsCheck
Date: Fri, 12 May 2023 06:14:53 +0000
Message-ID: <231417.patch.8340587cfd70@nixpkgs.nixlore.dev>
In-Reply-To: <231417@nixpkgs.nixlore.dev>
References: <231417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231417/commits/8340587cfd7069eb78ed05629634f8a7dea5cbc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icnsutil/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
index cb5aa5c0e363..46c1fcae3fac 100644
--- a/pkgs/development/python-modules/icnsutil/default.nix
+++ b/pkgs/development/python-modules/icnsutil/default.nix
@@ -1,7 +1,7 @@
 { lib
-, python
-, fetchFromGitHub
 , buildPythonPackage
+, fetchFromGitHub
+, python
 , pythonOlder
 }:
 
@@ -19,13 +19,15 @@ buildPythonPackage rec {
     hash = "sha256-tiq8h6s2noWLBIOIWcj8jfSqJFN01ee2uoHN4aFwn7s=";
   };
 
-  doCheck = true;
-
   checkPhase = ''
     ${python.interpreter} tests/test_icnsutil.py
     ${python.interpreter} tests/test_cli.py
   '';
 
+  pythonImportsCheck = [
+    "icnsutil"
+  ];
+
   meta = with lib; {
     description = "Create and extract .icns files";
     homepage = "https://github.com/relikd/icnsutil";
