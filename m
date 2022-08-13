From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cargo: build with stage2 rustc
Date: Sat, 13 Aug 2022 17:14:54 +0000
Message-ID: <186466.patch.0440182aff2f@nixpkgs.nixlore.dev>
In-Reply-To: <186466@nixpkgs.nixlore.dev>
References: <186466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186466/commits/0440182aff2f2ee9126aecfec99498b45e4d7236
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other fixes:
- move zlib to nativeBuildInputs, it is used to compress man pages
- remove cmake, it is not used
---
 pkgs/development/compilers/rust/cargo.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 2d8361eb2a4e..512279d533fb 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -4,7 +4,7 @@
 , CoreFoundation, Security
 }:
 
-rustPlatform.buildRustPackage {
+stdenv.mkDerivation {
   pname = "cargo";
   inherit (rustc) version src;
 
@@ -17,11 +17,26 @@ rustPlatform.buildRustPackage {
   # changes hash of vendor directory otherwise
   dontUpdateAutotoolsGnuConfigScripts = true;
 
+  configurePhase = ''
+    runHook preConfigure
+    runHook postConfigure
+  '';
+
   nativeBuildInputs = [
-    pkg-config cmake installShellFiles makeWrapper
+    pkg-config installShellFiles makeWrapper zlib
     (lib.getDev pkgsHostHost.curl)
+
+    rustc
+    rustPlatform.cargoSetupHook
+    rustPlatform.cargoInstallHook
+    rustPlatform.cargoBuildHook
+    rustPlatform.cargoCheckHook
   ];
-  buildInputs = [ cacert file curl python3 openssl zlib ]
+
+  cargoBuildType = "release";
+  cargoCheckType = "release";
+
+  buildInputs = [ cacert file curl python3 openssl ]
     ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
 
   # cargo uses git-rs which is made for a version of libgit2 from recent master that
