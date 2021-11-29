From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.ocsigen=5Fderiving:_0.8.1_=E2=86=92_0?= =?utf-8?q?.8.2?=
Date: Mon, 29 Nov 2021 19:28:02 +0000
Message-ID: <147924.patch.c5f62582ed16@nixpkgs.nixlore.dev>
In-Reply-To: <147924@nixpkgs.nixlore.dev>
References: <147924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147924/commits/c5f62582ed16866e78b211c3d3a38f6702d320a6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocsigen-deriving/default.nix              | 32 ++++++-------------
 1 file changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix b/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix
index 9db6526dbaf7..d2e20838ecaf 100644
--- a/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-deriving/default.nix
@@ -5,46 +5,34 @@
 , findlib
 , ocamlbuild
 , oasis
-, ocaml_optcomp
 , camlp4
 , num
 }:
 
-let param =
-  if lib.versionAtLeast ocaml.version "4.03"
-  then {
-    version = "0.8.1";
-    sha256 = "03vzrybdpjydbpil97zmir71kpsn2yxkjnzysma7fvybk8ll4zh9";
-    buildInputs = [ num ];
-  } else {
-    version = "0.7.1";
-    sha256 = "0gg3nr3iic4rwqrcc0qvfm9x0x57zclvdsnpy0z8rv2fl5isbzms";
-  };
-in
-
-let inherit (param) version; in
+if !lib.versionAtLeast ocaml.version "4.03"
+then throw "ocsigen-deriving is not available of OCaml ${ocaml.version}"
+else
 
-stdenv.mkDerivation {
-  pname = "ocsigen-deriving";
-  inherit version;
+stdenv.mkDerivation rec {
+  pname = "ocaml${ocaml.version}-ocsigen-deriving";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "deriving";
     rev = version;
-    inherit (param) sha256;
+    sha256 = "sha256:09rp9mrr551na0nmclpxddlrkb6l2d7763xv14xfx467kff3z0wf";
   };
 
-  buildInputs = [ ocaml findlib ocamlbuild oasis ocaml_optcomp camlp4 ]
-    ++ (param.buildInputs or [ ]);
-
   createFindlibDestdir = true;
 
+  buildInputs = [ ocaml findlib ocamlbuild oasis camlp4 num ];
+
   meta = {
     homepage = "https://github.com/ocsigen/deriving";
     description = "Extension to OCaml for deriving functions from type declarations";
     license = lib.licenses.mit;
-    platforms = ocaml.meta.platforms or [ ];
+    inherit (ocaml.meta) platforms;
     maintainers = with lib.maintainers; [
       gal_bolle
       vbgl
