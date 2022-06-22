From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ke:_0.4_=E2=86=92_0.6?=
Date: Wed, 22 Jun 2022 14:56:07 +0000
Message-ID: <178582.patch.460743859e8f@nixpkgs.nixlore.dev>
In-Reply-To: <178582@nixpkgs.nixlore.dev>
References: <178582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178582/commits/460743859e8f43b1c908a72c735a2de28e64749c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ke/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ke/default.nix b/pkgs/development/ocaml-modules/ke/default.nix
index f14383207ea6..243824947983 100644
--- a/pkgs/development/ocaml-modules/ke/default.nix
+++ b/pkgs/development/ocaml-modules/ke/default.nix
@@ -5,21 +5,19 @@
 
 buildDunePackage rec {
   pname = "ke";
-  version = "0.4";
-
-  useDune2 = true;
+  version = "0.6";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ke/releases/download/v${version}/ke-v${version}.tbz";
-    sha256 = "13c9xy60vmq29mnwpg3h3zgl6gjbjfwbx1s0crfc6xwvark0zxnx";
+    url = "https://github.com/mirage/ke/releases/download/v${version}/ke-${version}.tbz";
+    sha256 = "sha256-YSFyB+IgCwSxd1lzZhD/kggmmmR/hUy1rnLNrA1nIwU=";
   };
 
-  propagatedBuildInputs = [ bigarray-compat fmt ];
+  propagatedBuildInputs = [ fmt ];
 
   checkInputs = [ alcotest bigstringaf ];
   doCheck = true;
 
-  minimumOCamlVersion = "4.03";
+  minimalOCamlVersion = "4.08";
 
   meta = {
     description = "Fast implementation of queue in OCaml";
