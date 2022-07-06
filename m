From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.chacha:_1.0.0_=E2=86=92_1.1.0?=
Date: Wed, 06 Jul 2022 05:35:59 +0000
Message-ID: <180314.patch.75807b4a5ad2@nixpkgs.nixlore.dev>
In-Reply-To: <180314@nixpkgs.nixlore.dev>
References: <180314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180314/commits/75807b4a5ad22cae0b661386049fa81dcd41b13f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/chacha/default.nix          | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
index 21bae79ab5f8..ebd73b519f95 100644
--- a/pkgs/development/ocaml-modules/chacha/default.nix
+++ b/pkgs/development/ocaml-modules/chacha/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildDunePackage
-, fetchurl
+, fetchFromGitHub
+, fetchpatch
 , ocaml
 
 , alcotest
@@ -10,16 +11,22 @@
 
 buildDunePackage rec {
   pname = "chacha";
-  version = "1.0.0";
+  version = "1.1.0";
 
-  src = fetchurl {
-    url = "https://github.com/abeaumont/ocaml-chacha/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "sha256-t8dOMQQDpje0QbuOhjSIa3xnXuXcxMVTLENa/rwdgA4=";
+  src = fetchFromGitHub {
+    owner = "abeaumont";
+    repo = "ocaml-chacha";
+    rev = version;
+    sha256 = "sha256-PmeiFloU0k3SqOK1VjaliiCEzDzrzyMSasgnO5fJS1k=";
   };
 
-  useDune2 = true;
+  # Ensure compatibility with cstruct ≥ 6.1.0
+  patches = [ (fetchpatch {
+    url = "https://github.com/abeaumont/ocaml-chacha/commit/fbe4a0a808226229728a68f278adf370251196fd.patch";
+    sha256 = "sha256-y7X9toFDrgdv3qmFmUs7K7QS+Gy45rRLulKy48m7uqc=";
+  })];
 
-  minimumOCamlVersion = "4.02";
+  minimalOCamlVersion = "4.02";
 
   propagatedBuildInputs = [ cstruct mirage-crypto ];
 
