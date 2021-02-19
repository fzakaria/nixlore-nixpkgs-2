From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.janeStreet: take part in fixpoint for OCaml == 4.07
Date: Fri, 19 Feb 2021 15:35:45 +0000
Message-ID: <113696.patch.193bf2f84ea1@nixpkgs.nixlore.dev>
In-Reply-To: <113696@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696/commits/193bf2f84ea1b3fdc15f7030b02954fc12efc234
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes overrides to the janeStreet set work as expected by
making the janeStreet set take part in the ocamlPackages fixpoint for
janeStreet 0.12, i. e. OCaml == 4.07
---
 .../ocaml-modules/janestreet/0.12.nix         | 23 +++++++++++++------
 pkgs/top-level/ocaml-packages.nix             |  6 +++--
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.12.nix b/pkgs/development/ocaml-modules/janestreet/0.12.nix
index 295960764dc5..608a987e05eb 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.12.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.12.nix
@@ -1,13 +1,22 @@
-{ janePackage
-, ctypes
-, num
-, octavius
-, ppxlib
-, re
+{ self
+, super
 , openssl
 }:
 
-rec {
+let
+  inherit (super)
+    janePackage
+    ctypes
+    num
+    octavius
+    ppxlib
+    re
+    ;
+in
+
+with self;
+
+{
 
   ocaml-compiler-libs = janePackage {
     pname = "ocaml-compiler-libs";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 35a9b3fe0028..be45308ffa83 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1261,9 +1261,11 @@ let
     }
     else if lib.versionOlder "4.07" ocaml.version
     then import ../development/ocaml-modules/janestreet/0.12.nix {
-      inherit ctypes janePackage num octavius re;
+      super = self // {
+        ppxlib = ppxlib.override { version = "0.8.1"; };
+      };
+      self = self.janeStreet;
       inherit (pkgs) openssl;
-      ppxlib = ppxlib.override { version = "0.8.1"; };
     }
     else import ../development/ocaml-modules/janestreet {
       inherit janePackage ocamlbuild angstrom ctypes cryptokit;
