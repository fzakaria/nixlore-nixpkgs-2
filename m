From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hacl-star-raw: fix build
Date: Thu, 04 May 2023 12:52:44 +0000
Message-ID: <229896.patch.52801e32b204@nixpkgs.nixlore.dev>
In-Reply-To: <229896@nixpkgs.nixlore.dev>
References: <229896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229896/commits/52801e32b2042cfc2e43ce7402e62029db12ae3f
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/hacl-star/raw.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
index ce076ca779ad..027d6fe17854 100644
--- a/pkgs/development/ocaml-modules/hacl-star/raw.nix
+++ b/pkgs/development/ocaml-modules/hacl-star/raw.nix
@@ -38,12 +38,14 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
+  preInstall = ''
+    mkdir $out
+    mkdir -p $OCAMLFIND_DESTDIR/stublibs
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    echo $OCAMLFIND_DESTDIR
-    mkdir $out
-    mkdir -p $OCAMLFIND_DESTDIR/stublibs
     make -C hacl-star-raw install
 
     runHook postInstall
