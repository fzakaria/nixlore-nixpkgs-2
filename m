From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppxlib: add ppxlib 0.20.0
Date: Sun, 20 Dec 2020 11:10:53 +0000
Message-ID: <107248.patch.82e1ccfa8c46@nixpkgs.nixlore.dev>
In-Reply-To: <107248@nixpkgs.nixlore.dev>
References: <107248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107248/commits/82e1ccfa8c464a941232d52ed37441e79fe95beb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppxlib/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index d5b09b1ddc21..a3bd19f679ff 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -1,21 +1,31 @@
 { lib, fetchFromGitHub, buildDunePackage, ocaml
 , version ? if lib.versionAtLeast ocaml.version "4.07" then "0.15.0" else "0.13.0"
-, ocaml-compiler-libs, ocaml-migrate-parsetree, ppx_derivers, stdio
+, ocaml-compiler-libs, ppx_derivers, stdio
 , stdlib-shims
+, ocaml-migrate-parsetree-1-8, ocaml-migrate-parsetree-2-1
 }:
 
 let param = {
   "0.8.1" = {
     sha256 = "0vm0jajmg8135scbg0x60ivyy5gzv4abwnl7zls2mrw23ac6kml6";
     max_version = "4.10";
+    ocaml-migrate-parsetree = ocaml-migrate-parsetree-1-8;
   };
   "0.13.0" = {
     sha256 = "0c54g22pm6lhfh3f7s5wbah8y48lr5lj3cqsbvgi99bly1b5vqvl";
+    ocaml-migrate-parsetree = ocaml-migrate-parsetree-1-8;
   };
   "0.15.0" = {
     sha256 = "1p037kqj5858xrhh0dps6vbf4fnijla6z9fjz5zigvnqp4i2xkrn";
     min_version = "4.07";
     useDune2 = true;
+    ocaml-migrate-parsetree = ocaml-migrate-parsetree-1-8;
+  };
+  "0.20.0" = {
+    sha256 = "0nwwvh58hf18wpfh6i5mgsykiaw0rj9vy5id4xmja36s3pm5bcn3";
+    useDune2 = true;
+    min_version = "4.07";
+    ocaml-migrate-parsetree = ocaml-migrate-parsetree-2-1;
   };
 }."${version}"; in
 
@@ -38,7 +48,7 @@ buildDunePackage rec {
   };
 
   propagatedBuildInputs = [
-    ocaml-compiler-libs ocaml-migrate-parsetree ppx_derivers stdio
+    ocaml-compiler-libs param.ocaml-migrate-parsetree ppx_derivers stdio
     stdlib-shims
   ];
 
