From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python310Packages.owslib: add pythonImportsCheck
Date: Tue, 21 Feb 2023 12:41:50 +0000
Message-ID: <217498.patch.4ef266eab4ba@nixpkgs.nixlore.dev>
In-Reply-To: <217498@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498/commits/4ef266eab4ba4b5e2401db3d11bfe2cb5762fe9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/owslib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index d3ddcb6afeed..07617bcaacb9 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -12,6 +12,7 @@
 buildPythonPackage rec {
   pname = "owslib";
   version = "0.28.0";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
@@ -39,6 +40,10 @@ buildPythonPackage rec {
   # 'tests' dir not included in pypy distribution archive.
   doCheck = false;
 
+  pythonImportsCheck = [
+    "owslib"
+  ];
+
   meta = with lib; {
     description = "client for Open Geospatial Consortium web service interface standards";
     homepage = "https://www.osgeo.org/projects/owslib/";
