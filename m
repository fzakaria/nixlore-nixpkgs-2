From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.hpack:_0.9.0_=E2=86=92_0.10.0?=
Date: Sat, 08 Apr 2023 07:40:41 +0000
Message-ID: <225270.patch.3999ff8747ea@nixpkgs.nixlore.dev>
In-Reply-To: <225270@nixpkgs.nixlore.dev>
References: <225270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225270/commits/3999ff8747ea1d06477d67a8bc1f8e7a3edc7324
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.paf: 0.4.0 → 0.5.0

ocamlPackages.http-mirage-client: 0.0.2 → 0.0.3
---
 .../ocaml-modules/hpack/default.nix           |  7 +--
 .../http-mirage-client/default.nix            | 13 +-----
 pkgs/development/ocaml-modules/paf/cohttp.nix |  1 -
 .../development/ocaml-modules/paf/default.nix | 13 +-----
 pkgs/development/ocaml-modules/paf/le.nix     | 44 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 6 files changed, 8 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/paf/le.nix

diff --git a/pkgs/development/ocaml-modules/hpack/default.nix b/pkgs/development/ocaml-modules/hpack/default.nix
index 5ebb14f30b88..20a0456d7449 100644
--- a/pkgs/development/ocaml-modules/hpack/default.nix
+++ b/pkgs/development/ocaml-modules/hpack/default.nix
@@ -7,14 +7,15 @@
 
 buildDunePackage rec {
   pname = "hpack";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchurl {
     url = "https://github.com/anmonteiro/ocaml-h2/releases/download/${version}/h2-${version}.tbz";
-    sha256 = "sha256-7gjRhJs2mufQbImAXiKFT9mZ1kHGSHHwjCVZM5f0C14=";
+    hash = "sha256-n9avpVL6HD2KBON2FpnUeuH3HOUDOA29iSmjdcxMRvE=";
   };
 
-  minimalOCamlVersion = "4.04";
+  duneVersion = "3";
+  minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
     angstrom
diff --git a/pkgs/development/ocaml-modules/http-mirage-client/default.nix b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
index 08b3758d53ed..434482bdc3bc 100644
--- a/pkgs/development/ocaml-modules/http-mirage-client/default.nix
+++ b/pkgs/development/ocaml-modules/http-mirage-client/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchurl
-, fetchpatch
 , buildDunePackage
 , h2
 , httpaf
@@ -17,24 +16,16 @@
 
 buildDunePackage rec {
   pname = "http-mirage-client";
-  version = "0.0.2";
+  version = "0.0.3";
 
   duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/roburio/http-mirage-client/releases/download/v${version}/http-mirage-client-${version}.tbz";
-    hash = "sha256-stom13t3Kn1ehkeURem39mxhd3Lmlz8z9m3tHGcp5vY=";
+    hash = "sha256-6PMxZQfPiDTFbj9gOO2tW5FHF0MUP5tOySjkYg+QwGA=";
   };
 
-  # Make tests use mirage-crypto
-  patches = lib.lists.map fetchpatch [
-    { url = "https://github.com/roburio/http-mirage-client/commit/c6cd38db9c23ac23e7c3e4cf2d41420f58034e8d.patch";
-      hash = "sha256-b3rurqF0DxLpVQEhVfROwc7qyul0Fjfl3zhD8AkzemU="; }
-    { url = "https://github.com/roburio/http-mirage-client/commit/0a5367e7c6d9b7f45c88493f7a596f7a83e8c7d5.patch";
-      hash = "sha256-Q6YlfuiAfsyhty9EvoBetvekuU25KjrH5wwGwYTAAiA="; }
-    ];
-
   propagatedBuildInputs = [
     h2
     httpaf
diff --git a/pkgs/development/ocaml-modules/paf/cohttp.nix b/pkgs/development/ocaml-modules/paf/cohttp.nix
index e7e0273e5234..2f2891493061 100644
--- a/pkgs/development/ocaml-modules/paf/cohttp.nix
+++ b/pkgs/development/ocaml-modules/paf/cohttp.nix
@@ -22,7 +22,6 @@ buildDunePackage {
   inherit (paf)
     version
     src
-    patches
     ;
 
   duneVersion = "3";
diff --git a/pkgs/development/ocaml-modules/paf/default.nix b/pkgs/development/ocaml-modules/paf/default.nix
index 6345499ca283..3fddb162d465 100644
--- a/pkgs/development/ocaml-modules/paf/default.nix
+++ b/pkgs/development/ocaml-modules/paf/default.nix
@@ -1,7 +1,6 @@
 { buildDunePackage
 , lib
 , fetchurl
-, fetchpatch
 , mirage-stack
 , mirage-time
 , h2
@@ -25,21 +24,13 @@
 
 buildDunePackage rec {
   pname = "paf";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/paf-le-chien/releases/download/${version}/paf-${version}.tbz";
-    hash = "sha256-ux8fk4XDdih4Ua9NGOJVSuPseJBPv6+6ND/esHrluQE=";
+    hash = "sha256-oWRvwb8DhtF3ltWaZ6moKmgadFUngruo1UOIaGNV/oM=";
   };
 
-  patches = [
-    # Compatibility with mirage-crypto 0.11.0
-    (fetchpatch {
-      url = "https://github.com/dinosaure/paf-le-chien/commit/2f308c1c4d3ff49d42136f8ff86a4385661e4d1b.patch";
-      hash = "sha256-jmSeUpoRoUMPUNEH3Av2LxgRZs+eAectK+CpoH+SdpY=";
-    })
-  ];
-
   minimalOCamlVersion = "4.08";
   duneVersion = "3";
 
diff --git a/pkgs/development/ocaml-modules/paf/le.nix b/pkgs/development/ocaml-modules/paf/le.nix
deleted file mode 100644
index a31575d4690b..000000000000
--- a/pkgs/development/ocaml-modules/paf/le.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, buildDunePackage
-, paf
-, dns-client-mirage
-, duration
-, emile
-, httpaf
-, letsencrypt
-, mirage-stack
-, mirage-time
-, tls-mirage
-, x509
-}:
-
-buildDunePackage {
-  pname = "paf-le";
-
-  inherit (paf)
-    version
-    src
-    patches
-  ;
-
-  duneVersion = "3";
-
-  propagatedBuildInputs = [
-    paf
-    dns-client-mirage
-    duration
-    emile
-    httpaf
-    letsencrypt
-    mirage-stack
-    mirage-time
-    tls-mirage
-    x509
-  ];
-
-  doCheck = true;
-
-  meta = paf.meta // {
-    description = "A CoHTTP client with its HTTP/AF implementation";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index bbe5c59e1f48..4ce6162788d3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1259,8 +1259,6 @@ let
 
     paf-cohttp = callPackage ../development/ocaml-modules/paf/cohttp.nix { };
 
-    paf-le = callPackage ../development/ocaml-modules/paf/le.nix { };
-
     parany = callPackage ../development/ocaml-modules/parany { };
 
     parmap = callPackage ../development/ocaml-modules/parmap { };
