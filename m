From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_ocamlPackages.cfstream:_1.3.1_=E2=86=92_1.3.2?=
Date: Sat, 11 Feb 2023 12:51:33 +0000
Message-ID: <215824.patch.12f5b04c83e8@nixpkgs.nixlore.dev>
In-Reply-To: <215824@nixpkgs.nixlore.dev>
References: <215824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215824/commits/12f5b04c83e8d5ddba1ac4ef63ca522ec8f22a96
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cfstream/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cfstream/default.nix b/pkgs/development/ocaml-modules/cfstream/default.nix
index b39cb471e4cb..0de51fbb5787 100644
--- a/pkgs/development/ocaml-modules/cfstream/default.nix
+++ b/pkgs/development/ocaml-modules/cfstream/default.nix
@@ -1,18 +1,18 @@
-{ lib, buildDunePackage, fetchFromGitHub, m4, core_kernel, ounit }:
+{ lib, buildDunePackage, fetchFromGitHub, m4, camlp-streams, core_kernel, ounit }:
 
 buildDunePackage rec {
   pname = "cfstream";
-  version = "1.3.1";
+  version = "1.3.2";
 
-  useDune2 = true;
+  duneVersion = "3";
 
-  minimumOCamlVersion = "4.04.1";
+  minimalOCamlVersion = "4.04.1";
 
   src = fetchFromGitHub {
     owner = "biocaml";
     repo   = pname;
     rev    = version;
-    sha256 = "0qnxfp6y294gjsccx7ksvwn9x5q20hi8sg24rjypzsdkmlphgdnd";
+    hash = "sha256-iSg0QsTcU0MT/Cletl+hW6bKyH0jkp7Jixqu8H59UmQ=";
   };
 
   patches = [ ./git_commit.patch ];
@@ -21,7 +21,7 @@ buildDunePackage rec {
 
   nativeBuildInputs = [ m4 ];
   checkInputs = [ ounit ];
-  propagatedBuildInputs = [ core_kernel ];
+  propagatedBuildInputs = [ camlp-streams core_kernel ];
 
   doCheck = true;
 
