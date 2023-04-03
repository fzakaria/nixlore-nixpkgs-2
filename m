From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages.serapi: 8.16.0+0.16.3 -> 8.17.0+0.17.0
Date: Mon, 03 Apr 2023 19:53:45 +0000
Message-ID: <224523.patch.8c6452473147@nixpkgs.nixlore.dev>
In-Reply-To: <224523@nixpkgs.nixlore.dev>
References: <224523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224523/commits/8c64524731475f2618010aef7d1808cd9c4480ee
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/development/coq-modules/serapi/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
index 260f6fb0a9d3..ac09d26935af 100644
--- a/pkgs/development/coq-modules/serapi/default.nix
+++ b/pkgs/development/coq-modules/serapi/default.nix
@@ -2,6 +2,7 @@
 
 let
   release = {
+    "8.17.0+0.17.0".sha256 = "sha256-I81qvaXpJfXcbFw8vyzYLzlnhPg1QD0lTqAFXhoZ0rI=";
     "8.16.0+0.16.3".sha256 = "sha256-22Kawp8jAsgyBTppwN5vmN7zEaB1QfPs0qKxd6x/7Uc=";
     "8.15.0+0.15.0".sha256 = "1vh99ya2dq6a8xl2jrilgs0rpj4j227qx8zvzd2v5xylx0p4bbrp";
     "8.14.0+0.14.0".sha256 = "1kh80yb791yl771qbqkvwhbhydfii23a7lql0jgifvllm2k8hd8d";
@@ -12,12 +13,13 @@ let
   };
 in
 
-(with lib; mkCoqDerivation rec {
+(with lib; mkCoqDerivation {
   pname = "serapi";
   inherit version release;
 
   defaultVersion =  with versions;
     lib.switch coq.version [
+      { case = isEq "8.17"; out = "8.17.0+0.17.0"; }
       { case = isEq "8.16"; out = "8.16.0+0.16.3"; }
       { case = isEq "8.15"; out = "8.15.0+0.15.0"; }
       { case = isEq "8.14"; out = "8.14.0+0.14.0"; }
@@ -39,6 +41,7 @@ in
       ppx_deriving_yojson
       ppx_import
       ppx_sexp_conv
+      ppx_hash
       sexplib
       yojson
       zarith # needed because of Coq
@@ -54,7 +57,7 @@ in
     homepage = "https://github.com/ejgallego/coq-serapi";
     description = "SerAPI is a library for machine-to-machine interaction with the Coq proof assistant";
     license = licenses.lgpl21Plus;
-    maintainers = [ maintainers.Zimmi48 ];
+    maintainers = with maintainers; [ alizter Zimmi48 ];
   };
 }).overrideAttrs(o:
   let inherit (o) version; in {
