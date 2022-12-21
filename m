From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.jwto:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 21 Dec 2022 06:49:28 +0000
Message-ID: <207066.patch.7cefadd7d50d@nixpkgs.nixlore.dev>
In-Reply-To: <207066@nixpkgs.nixlore.dev>
References: <207066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207066/commits/7cefadd7d50d0b50b32f3887f291df864be2b4f6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/jwto/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jwto/default.nix b/pkgs/development/ocaml-modules/jwto/default.nix
index 3950c13d3fcf..745f86dff52b 100644
--- a/pkgs/development/ocaml-modules/jwto/default.nix
+++ b/pkgs/development/ocaml-modules/jwto/default.nix
@@ -1,26 +1,26 @@
-{ lib, buildDunePackage, fetchFromGitHub, alcotest, cryptokit, fmt, yojson
+{ lib, buildDunePackage, fetchFromGitHub, alcotest, digestif, fmt, yojson
 , ppxlib
 , base64, re, ppx_deriving }:
 
 buildDunePackage rec {
   pname = "jwto";
-  version = "0.3.0";
+  version = "0.4.0";
 
-  useDune2 = true;
+  duneVersion = "3";
 
-  minimumOCamlVersion = "4.05";
+  minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "sporto";
     repo = "jwto";
     rev = version;
-    sha256 = "1p799zk8j9c0002xzi2x7ndj1bzqf14744ampcqndrjnsi7mq71s";
+    hash = "sha256-TOWwNyrOqboCm8Y4mM6GgtmxGO3NmyDdAX7m8CifA7Y=";
   };
 
   buildInputs = [ ppxlib ];
 
   propagatedBuildInputs =
-    [ cryptokit fmt yojson base64 re ppx_deriving ];
+    [ digestif fmt yojson base64 re ppx_deriving ];
 
   checkInputs = [ alcotest ];
 
