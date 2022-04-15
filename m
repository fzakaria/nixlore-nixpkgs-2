From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] Revert "lv2: move python3 to nativeBuildInputs"
Date: Fri, 15 Apr 2022 20:55:05 +0000
Message-ID: <168830.patch.f1d6afc1e5a2@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/f1d6afc1e5a2d44f5281e976cd7b360379984cdd
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5e4e9c3bc1c0b34697884496562eab818d4bd9c5.
---
 pkgs/development/compilers/llvm/10/default.nix   | 3 ---
 pkgs/development/libraries/audio/lv2/default.nix | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
index 1128df88bb20..e77adfe96d66 100644
--- a/pkgs/development/compilers/llvm/10/default.nix
+++ b/pkgs/development/compilers/llvm/10/default.nix
@@ -55,9 +55,6 @@ let
       echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
     '';
     mkExtraBuildCommands = cc: tools.mkExtraBuildCommands0 cc + ''
-      echo 1111
-      sleep 5
-
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
       ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
     '';
diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
index 8f57bf0d04f1..d0ef2e65c598 100644
--- a/pkgs/development/libraries/audio/lv2/default.nix
+++ b/pkgs/development/libraries/audio/lv2/default.nix
@@ -22,11 +22,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     wafHook
-    python3
   ];
 
   buildInputs = [
     libsndfile
+    python3
   ];
 
   wafConfigureFlags = [
