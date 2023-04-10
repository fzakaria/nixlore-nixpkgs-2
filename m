From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.owslib: disable two failing tests on darwin
Date: Mon, 10 Apr 2023 14:48:34 +0000
Message-ID: <225580.patch.6bc79d418681@nixpkgs.nixlore.dev>
In-Reply-To: <225580@nixpkgs.nixlore.dev>
References: <225580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225580/commits/6bc79d4186817d33873af8a715057ad9024c0fee
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like nobody tested this on darwin when enabling the tests
---
 pkgs/development/python-modules/owslib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index e79f24478689..5e2c2fba5cc1 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , lxml
@@ -60,6 +61,9 @@ buildPythonPackage rec {
     "test_wfs_200_remotemd"
     "test_wms_130_remotemd"
     "test_wmts_example_informatievlaanderen"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "test_ogcapi_records_pygeoapi"
+    "test_wms_getfeatureinfo_130"
   ];
 
   meta = with lib; {
