From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.janeStreet: take part in fixpoint for OCaml >= 4.08
Date: Fri, 19 Feb 2021 15:35:44 +0000
Message-ID: <113696.patch.dda962ec46c6@nixpkgs.nixlore.dev>
In-Reply-To: <113696@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696/commits/dda962ec46c61afd3436836d9045f9c7c25178ac
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes overrides to the janeStreet set work as expected by
making the janeStreet set take part in the ocamlPackages fixpoint for
janeStreet 0.14, i. e. OCaml >= 4.08
---
 .../ocaml-modules/janestreet/0.14.nix         | 55 +++++++++++--------
 pkgs/top-level/ocaml-packages.nix             |  6 +-
 2 files changed, 34 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index 738828e83086..37692e893000 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -1,30 +1,39 @@
-{ janePackage
-, alcotest
-, angstrom
-, angstrom-async
-, base64
-, cryptokit
-, ctypes
-, dune-configurator
-, faraday
-, inotify
-, js_of_ocaml
-, js_of_ocaml-ppx
-, lambdasoup
-, magic-mime
-, num
-, octavius
-, ppxlib
-, re
-, tyxml
-, uri-sexp
-, zarith
+{ self
+, super
 , openssl
-, ounit
 , zstd
 }:
 
-rec {
+let
+  inherit (super)
+    janePackage
+    alcotest
+    angstrom
+    angstrom-async
+    base64
+    cryptokit
+    ctypes
+    dune-configurator
+    faraday
+    inotify
+    js_of_ocaml
+    js_of_ocaml-ppx
+    lambdasoup
+    magic-mime
+    num
+    octavius
+    ppxlib
+    re
+    tyxml
+    uri-sexp
+    zarith
+    ounit
+    ;
+in
+
+with self;
+
+{
 
   accessor = janePackage {
     pname = "accessor";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 600c94ace9b2..35a9b3fe0028 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1255,10 +1255,8 @@ let
     janeStreet =
     if lib.versionOlder "4.08" ocaml.version
     then import ../development/ocaml-modules/janestreet/0.14.nix {
-      inherit alcotest angstrom angstrom-async base64 cryptokit ctypes
-        dune-configurator faraday inotify janePackage js_of_ocaml
-        js_of_ocaml-ppx lambdasoup magic-mime num octavius ounit
-        ppxlib re tyxml uri-sexp zarith;
+      super = self;
+      self = self.janeStreet;
       inherit (pkgs) openssl zstd;
     }
     else if lib.versionOlder "4.07" ocaml.version
