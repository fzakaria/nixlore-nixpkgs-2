From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timelib: 0.2.5 -> 0.3.0
Date: Sat, 20 May 2023 19:43:55 +0000
Message-ID: <233079.patch.c20f48fdb293@nixpkgs.nixlore.dev>
In-Reply-To: <233079@nixpkgs.nixlore.dev>
References: <233079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233079/commits/c20f48fdb293988b5778e6d6e3ef2e99539c2327
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timelib/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/timelib/default.nix b/pkgs/development/python-modules/timelib/default.nix
index e2f3cc1d3cc8..e0f76c0c2e65 100644
--- a/pkgs/development/python-modules/timelib/default.nix
+++ b/pkgs/development/python-modules/timelib/default.nix
@@ -1,18 +1,22 @@
 { lib
 , buildPythonPackage
+, cython
 , fetchPypi
 }:
 
 buildPythonPackage rec {
   pname = "timelib";
-  version = "0.2.5";
+  version = "0.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    extension = "zip";
-    sha256 = "6ac9f79b09b63bbc07db88525c1f62de1f6d50b0fd9937a0cb05e3d38ce0af45";
+    hash = "sha256-0bInBlVxhuYFjaiLoPhYN0AbKuneFX9ZNT3JeNglGHo=";
   };
 
+  nativeBuildInputs = [
+    cython
+  ];
+
   meta = with lib; {
     description = "Parse english textual date descriptions";
     homepage = "https://github.com/pediapress/timelib/";
