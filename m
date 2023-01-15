From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsLLVM.x264: fix build
Date: Sun, 15 Jan 2023 21:15:25 +0000
Message-ID: <210983.patch.90dcf0de6c4f@nixpkgs.nixlore.dev>
In-Reply-To: <210983@nixpkgs.nixlore.dev>
References: <210983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210983/commits/90dcf0de6c4f8f769af3eb52daeb1e18fdd875cc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x264/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
index 153790002390..fc7c49cc448f 100644
--- a/pkgs/development/libraries/x264/default.nix
+++ b/pkgs/development/libraries/x264/default.nix
@@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" "dev" ];
 
+  STRINGS = if stdenv.hostPlatform.useLLVM or false
+            then "${stdenv.cc.targetPrefix}llvm-strings"
+            else null;
+
   preConfigure = lib.optionalString (stdenv.buildPlatform.isx86_64 || stdenv.hostPlatform.isi686) ''
     # `AS' is set to the binutils assembler, but we need nasm
     unset AS
