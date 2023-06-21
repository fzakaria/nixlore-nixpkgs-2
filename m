From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.domain-local-await:_0.2.0_=E2=86=92_0?= =?utf-8?q?.2.1?=
Date: Wed, 21 Jun 2023 10:41:37 +0000
Message-ID: <238937.patch.89acbdc56956@nixpkgs.nixlore.dev>
In-Reply-To: <238937@nixpkgs.nixlore.dev>
References: <238937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238937/commits/89acbdc56956ff778898223f008961a48f7b73da
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also doCheck, to run tests
---
 .../ocaml-modules/domain-local-await/default.nix    | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/domain-local-await/default.nix b/pkgs/development/ocaml-modules/domain-local-await/default.nix
index b5c4c980f063..7d8345ce80fe 100644
--- a/pkgs/development/ocaml-modules/domain-local-await/default.nix
+++ b/pkgs/development/ocaml-modules/domain-local-await/default.nix
@@ -1,22 +1,31 @@
 { lib
 , buildDunePackage
 , fetchurl
+, alcotest
 , mdx
+, thread-table
 }:
 
 buildDunePackage rec {
   pname = "domain-local-await";
-  version = "0.2.0";
+  version = "0.2.1";
 
   minimalOCamlVersion = "5.0";
   duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/${pname}/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "2DCJsI3nGPtbXnU8jRvzR1iNAkNuekVy4Lid1qnHXDo=";
+    sha256 = "LQxshVpk9EnO2adGXBamF8Hw8CVTAzJ7W4yKIkSmLm4=";
   };
 
+  propagatedBuildInputs = [
+    thread-table
+  ];
+
+  doCheck = true;
+
   checkInputs = [
+    alcotest
     mdx
   ];
 
