From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] Set scriptname and mainProgram
Date: Tue, 07 Feb 2023 17:08:16 +0000
Message-ID: <215158.patch.911813ecd11c@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/911813ecd11cd3e363a9264497f44219e5cb0c55
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/default.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 5763301a7b43..68cef1a063ea 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -21,6 +21,7 @@ let
       # VM-specific information, manually extracted from building/<platformDir>/<vmName>/build/mvm
       platformDir
     , vmName
+    , scriptName
     , configureFlagsArray
     , configureFlags
     }:
@@ -83,7 +84,7 @@ let
 
       configureScript = "../../../../platforms/unix/config/configure";
 
-      inherit configureFlags;
+      configureFlags = ["--with-scriptname=${scriptName}" ] ++ configureFlags;
 
       buildFlags = "all";
 
@@ -118,6 +119,7 @@ let
 
       meta = {
         description = "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
+        mainProgram = scriptName;
         homepage = "https://opensmalltalk.org/";
         license = with lib.licenses; [ mit ];
         maintainers = with lib.maintainers; [ jakewaksbaum ];
@@ -128,9 +130,10 @@ let
 in
 if stdenv.targetPlatform.system == "aarch64-linux" then
   {
-    "squeak-cog-spur" = buildVM {
+    "squeak-cog-spur" = buildVM rec {
       platformDir = "linux64ARMv8";
       vmName = "squeak.cog.spur";
+      scriptName = "squeak";
       configureFlagsArray = ''(
         CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
         LIBS="-lrt"
@@ -139,13 +142,13 @@ if stdenv.targetPlatform.system == "aarch64-linux" then
         "--with-vmversion=5.0"
         "--with-src=src/spur64.cog"
         "--without-npsqueak"
-        "--with-scriptname=spur64"
         "--enable-fast-bitblt"
       ];
     };
     "squeak-stack-spur" = buildVM {
       platformDir = "linux64ARMv8";
       vmName = "squeak.stack.spur";
+      scriptName = "squeak";
       configureFlagsArray = ''(
         CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
         TARGET_ARCH="-march=armv8-a"
@@ -155,7 +158,6 @@ if stdenv.targetPlatform.system == "aarch64-linux" then
         "--with-src=src/spur64.stack"
         "--disable-cogit"
         "--without-npsqueak"
-        "--with-scriptname=spur64"
       ];
     };
   }
@@ -163,6 +165,7 @@ else if stdenv.targetPlatform.system == "x86_64-linux" then {
   "newspeak-cog-spur" = buildVM {
     platformDir = "linux64x64";
     vmName = "newspeak.cog.spur";
+    scriptName = "newspeak";
     configureFlagsArray = ''(
         CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
         TARGET_ARCH="-m64"
@@ -177,6 +180,7 @@ else if stdenv.targetPlatform.system == "x86_64-linux" then {
   "squeak.cog.spur" = buildVM {
     platformDir = "linux64x64";
     vmName = "squeak.cog.spur";
+    scriptName = "squeak";
     configureFlagsArray = ''(
         CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
         TARGET_ARCH="-m64"
@@ -184,7 +188,6 @@ else if stdenv.targetPlatform.system == "x86_64-linux" then {
     configureFlags = [
       "--with-vmversion=5.0"
       "--with-src=src/spur64.cog"
-      "--with-scriptname=spur64"
       "--without-npsqueak"
     ];
   };
