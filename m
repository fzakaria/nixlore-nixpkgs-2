From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] ocamlPackages.ocaml_libvirt: run phase hooks
Date: Wed, 26 May 2021 14:48:04 +0000
Message-ID: <124504.patch.0ac1114156d5@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/0ac1114156d51d378e784d1db0af78538511c7ea
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-libvirt/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
index 63056481199f..5c40e52b9e50 100644
--- a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
@@ -19,9 +19,13 @@ stdenv.mkDerivation rec {
 
   createFindlibDestdir = true;
 
-  buildPhase = "make all opt CPPFLAGS=-Wno-error";
+  buildPhase = ''
+    runHook preBuild
+    make all opt CPPFLAGS=-Wno-error
+    runHook postBuild
+  '';
 
-  installPhase = "make install-opt";
+  installTargets = [ "install-opt" ];
 
   meta = with lib; {
     description = "OCaml bindings for libvirt";
