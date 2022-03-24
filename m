From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/46] ocamlPackages.data-encoding: 0.4.0 -> 0.5.3
Date: Thu, 24 Mar 2022 17:37:28 +0000
Message-ID: <165661.patch.4e4e596718bb@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/4e4e596718bbc1384fa35a18241ff6e6b7b251b3
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/data-encoding/default.nix     | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/data-encoding/default.nix b/pkgs/development/ocaml-modules/data-encoding/default.nix
index f7036d38d388..461a1bb37672 100644
--- a/pkgs/development/ocaml-modules/data-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/data-encoding/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitLab
 , buildDunePackage
+, ocaml
 , ezjsonm
 , zarith
 , hex
@@ -8,19 +9,20 @@
 , json-data-encoding-bson
 , alcotest
 , crowbar
+, either
+, zarith_stubs_js
 }:
 
-buildDunePackage {
+buildDunePackage rec {
   pname = "data-encoding";
-  version = "0.4.0";
+  version = "0.5.3";
 
   src = fetchFromGitLab {
     owner = "nomadic-labs";
-    repo = "data-encoding";
-    rev = "v0.4";
-    sha256 = "1f88l9azpfk730hps5v6zlg4yyyyhj1gl27qy3cbbkzjc82d2rhx";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-HMNpjh5x7vU/kXQNRjJtOvShEENoNuxjNNPBJfm+Rhg=";
   };
-  useDune2 = true;
 
   propagatedBuildInputs = [
     ezjsonm
@@ -28,6 +30,8 @@ buildDunePackage {
     hex
     json-data-encoding
     json-data-encoding-bson
+    either
+    zarith_stubs_js
   ];
 
   checkInputs = [
@@ -42,5 +46,6 @@ buildDunePackage {
     description = "Library of JSON and binary encoding combinators";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ulrikstrid ];
+    inherit (ocaml.meta) platforms;
   };
 }
