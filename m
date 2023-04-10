From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.owslib: disable two failing tests on darwin
Date: Mon, 10 Apr 2023 12:25:21 +0000
Message-ID: <225570.patch.ef157bd97016@nixpkgs.nixlore.dev>
In-Reply-To: <225570@nixpkgs.nixlore.dev>
References: <225570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225570/commits/ef157bd9701601ef711aece90c7a083e340112eb
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like nobody tested this on darwin when enabling the tests

(cherry picked from commit 6bc79d4186817d33873af8a715057ad9024c0fee)
---
 pkgs/development/python-modules/owslib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index beecdb867c69..5646c1a3ad97 100644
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
