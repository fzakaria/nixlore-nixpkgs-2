From: "Sebastian Ullrich" <sebasti@nullri.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elan: use LLVM toolchain like upstream
Date: Mon, 24 Apr 2023 15:03:00 +0000
Message-ID: <227969.patch.9d821b551bfb@nixpkgs.nixlore.dev>
In-Reply-To: <227969@nixpkgs.nixlore.dev>
References: <227969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227969/commits/9d821b551bfbc9d17dd06c05fd7d82e1b1e55ea2
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/elan/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/elan/default.nix b/pkgs/applications/science/logic/elan/default.nix
index fb040bbf884b..ffd3ba77afc7 100644
--- a/pkgs/applications/science/logic/elan/default.nix
+++ b/pkgs/applications/science/logic/elan/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, runCommand, patchelf, makeWrapper, pkg-config, curl, runtimeShell
-, openssl, zlib, fetchFromGitHub, rustPlatform, libiconv }:
+, openssl, zlib, fetchFromGitHub, rustPlatform, libiconv, llvmPackages_15 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "elan";
@@ -25,11 +25,11 @@ rustPlatform.buildRustPackage rec {
   patches = lib.optionals stdenv.isLinux [
     # Run patchelf on the downloaded binaries.
     # This is necessary because Lean 4 is now dynamically linked.
-    (runCommand "0001-dynamically-patchelf-binaries.patch" {
-        CC = stdenv.cc;
-        cc = "${stdenv.cc}/bin/cc";
-        ar = "${stdenv.cc}/bin/ar";
-        patchelf = patchelf;
+    (runCommand "0001-dynamically-patchelf-binaries.patch" rec {
+        CC = llvmPackages_15.clangUseLLVM;
+        cc = "${CC}/bin/cc";
+        ar = "${CC}/bin/ar";
+        inherit patchelf;
         shell = runtimeShell;
       } ''
      export dynamicLinker=$(cat $CC/nix-support/dynamic-linker)
