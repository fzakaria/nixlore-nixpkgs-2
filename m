From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_075/100]_ocamlPackages.chacha:_1.0.0_=E2=86=92_1.1.0?=
Date: Thu, 07 Jul 2022 05:22:53 +0000
Message-ID: <180424.patch.b6236dbddb68@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/b6236dbddb6852a9567588f1a87ba2521bb71e58
X-GitHub-Login: IceCodeNew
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
 
