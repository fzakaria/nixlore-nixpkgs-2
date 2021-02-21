From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wllvm: 1.2.8 -> 1.2.9
Date: Sun, 21 Feb 2021 18:17:07 +0000
Message-ID: <113937.patch.196c49c28f7d@nixpkgs.nixlore.dev>
In-Reply-To: <113937@nixpkgs.nixlore.dev>
References: <113937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113937/commits/196c49c28f7d1e11c92e816dd440e13e2b92c7d0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wllvm/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wllvm/default.nix b/pkgs/development/tools/wllvm/default.nix
index 85dbc4f731a1..30198d310c7d 100644
--- a/pkgs/development/tools/wllvm/default.nix
+++ b/pkgs/development/tools/wllvm/default.nix
@@ -1,15 +1,20 @@
-{ lib, python3Packages }:
+{ clang, lib, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  version = "1.2.8";
+  version = "1.2.9";
   pname = "wllvm";
   name = "${pname}-${version}";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1d88fzg4ba4r3hwrinnv6agiyj3xxdy4yryb8wz2ml51nc6bi591";
+    sha256 = "sha256-gfP1MVE35gmW60M/prY79oFvPHGkmPU6G/KUg7EOWI0=";
   };
 
+  checkInputs = [ clang ];
+  installCheckPhase = ''
+    LLVM_COMPILER=clang $out/bin/wllvm --version
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/travitch/whole-program-llvm";
     description = "A wrapper script to build whole-program LLVM bitcode files";
