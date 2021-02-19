From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.janeStreet: take part in fixpoint for OCaml < 4.07
Date: Fri, 19 Feb 2021 15:35:46 +0000
Message-ID: <113696.patch.437b3fb2aff8@nixpkgs.nixlore.dev>
In-Reply-To: <113696@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696/commits/437b3fb2aff8451fbe016017591ead62b9e6e25b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes overrides to the janeStreet set work as expected by
making the janeStreet set take part in the ocamlPackages fixpoint for
janeStreet 0.11, i. e. OCaml < 4.07
---
 .../ocaml-modules/janestreet/default.nix      | 30 +++++++++++++++----
 pkgs/top-level/ocaml-packages.nix             |  8 ++---
 2 files changed, 29 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
index a4c026ffb8b2..1f3016b28786 100644
--- a/pkgs/development/ocaml-modules/janestreet/default.nix
+++ b/pkgs/development/ocaml-modules/janestreet/default.nix
@@ -1,10 +1,30 @@
-{ janePackage, ocamlbuild, angstrom, cryptokit, ctypes,
-  magic-mime, ocaml-migrate-parsetree, octavius, ounit, ppx_deriving, re,
-  num, openssl
-, ppxlib
+{ self
+, super
+, openssl
 }:
 
-rec {
+let
+  inherit (super)
+    janePackage
+    ocamlbuild
+    angstrom
+    cryptokit
+    ctypes
+    magic-mime
+    ocaml-migrate-parsetree
+    octavius
+    ounit
+    ppx_deriving
+    re
+    num
+    ppxlib
+    ;
+
+in
+
+with self;
+
+{
 
   ocaml-compiler-libs = janePackage {
     pname = "ocaml-compiler-libs";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index be45308ffa83..aceaa1917954 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1268,11 +1268,11 @@ let
       inherit (pkgs) openssl;
     }
     else import ../development/ocaml-modules/janestreet {
-      inherit janePackage ocamlbuild angstrom ctypes cryptokit;
-      inherit magic-mime num ocaml-migrate-parsetree octavius ounit;
-      inherit ppx_deriving re;
+      super = self // {
+        ppxlib = ppxlib.override { version = "0.8.1"; };
+      };
+      self = self.janeStreet;
       inherit (pkgs) openssl;
-      ppxlib = ppxlib.override { version = "0.8.1"; };
     };
 
     janeStreet_0_9_0 = import ../development/ocaml-modules/janestreet/old.nix {
