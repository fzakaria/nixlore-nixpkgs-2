From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc984Binary: enable strictDeps
Date: Sun, 13 Dec 2026 20:32:22 +0000
Message-ID: <602007.patch.824239e93d9e@nixpkgs.nixlore.dev>
In-Reply-To: <602007@nixpkgs.nixlore.dev>
References: <602007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602007/commits/824239e93d9ef1d36a586d202e961381de796ca7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.8.4-binary.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
index 50fb1be83bfa..fc4d17f801b8 100644
--- a/pkgs/development/compilers/ghc/9.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.8.4-binary.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   perl,
   gcc,
@@ -204,8 +205,14 @@ stdenv.mkDerivation {
 
   src = fetchurl binDistUsed.src;
 
+  strictDeps = true;
+
   nativeBuildInputs = [ perl ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of the installed scripts
+  ];
+
   # Set LD_LIBRARY_PATH or equivalent so that the programs running as part
   # of the bindist installer can find the libraries they expect.
   # Cannot patchelf beforehand due to relative RPATHs that anticipate
