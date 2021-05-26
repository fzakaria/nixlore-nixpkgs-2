From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] ocamlPackages.xml-light: run phase hooks
Date: Wed, 26 May 2021 14:47:59 +0000
Message-ID: <124504.patch.c6202a2bd842@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/c6202a2bd842993938914ede8a0857c09c635563
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xml-light/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/xml-light/default.nix b/pkgs/development/ocaml-modules/xml-light/default.nix
index a6db0dc78705..9c938431188d 100644
--- a/pkgs/development/ocaml-modules/xml-light/default.nix
+++ b/pkgs/development/ocaml-modules/xml-light/default.nix
@@ -16,14 +16,18 @@ stdenv.mkDerivation {
   createFindlibDestdir = true;
 
   buildPhase = ''
+    runHook preBuild
     make all
     make opt
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     make install_ocamlfind
     mkdir -p $out/share
     cp -vai doc $out/share/
+    runHook postInstall
   '';
 
   meta = {
