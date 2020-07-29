From: "Lily Ballard" <lily@sb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update stdenv adapters for the modified mkDerivation
Date: Wed, 29 Jul 2020 22:33:51 +0000
Message-ID: <94198.patch.db631b499da9@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198/commits/db631b499da9ff633eabae1f05d206042f1eecad
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 8b23d3dadd2c..0813f23a3f73 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -42,9 +42,9 @@ rec {
     { mkDerivation = args:
       if stdenv'.hostPlatform.isDarwin
       then throw "Cannot build fully static binaries on Darwin/macOS"
-      else stdenv'.mkDerivation (args // {
-        NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
-        configureFlags = (args.configureFlags or []) ++ [
+      else (stdenv'.mkDerivation args).overrideAttrs (super: {
+        NIX_CFLAGS_LINK = toString (super.NIX_CFLAGS_LINK or "") + " -static";
+        configureFlags = (super.configureFlags or []) ++ [
             "--disable-shared" # brrr...
           ];
       });
@@ -54,14 +54,14 @@ rec {
   # Return a modified stdenv that builds static libraries instead of
   # shared libraries.
   makeStaticLibraries = stdenv: stdenv //
-    { mkDerivation = args: stdenv.mkDerivation (args // {
+    { mkDerivation = args: (stdenv.mkDerivation args).overrideAttrs (super: {
         dontDisableStatic = true;
-        configureFlags = (args.configureFlags or []) ++ [
+        configureFlags = (super.configureFlags or []) ++ [
           "--enable-static"
           "--disable-shared"
         ];
-        cmakeFlags = (args.cmakeFlags or []) ++ [ "-DBUILD_SHARED_LIBS:BOOL=OFF" ];
-        mesonFlags = (args.mesonFlags or []) ++ [ "-Ddefault_library=static" ];
+        cmakeFlags = (super.cmakeFlags or []) ++ [ "-DBUILD_SHARED_LIBS:BOOL=OFF" ];
+        mesonFlags = (super.mesonFlags or []) ++ [ "-Ddefault_library=static" ];
       });
     };
 
@@ -70,8 +70,8 @@ rec {
      consuming derivations
   */
   propagateBuildInputs = stdenv: stdenv //
-    { mkDerivation = args: stdenv.mkDerivation (args // {
-        propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ (args.buildInputs or []);
+    { mkDerivation = args: (stdenv.mkDerivation args).overrideAttrs (super: {
+        propagatedBuildInputs = (super.propagatedBuildInputs or []) ++ (super.buildInputs or []);
         buildInputs = [];
       });
     };
@@ -87,7 +87,7 @@ rec {
            stdenv;
   */
   addAttrsToDerivation = extraAttrs: stdenv: stdenv //
-    { mkDerivation = args: stdenv.mkDerivation (args // extraAttrs); };
+    { mkDerivation = args: (stdenv.mkDerivation args).overrideAttrs (_: extraAttrs); };
 
 
   /* Return a modified stdenv that builds packages with GCC's coverage
@@ -181,17 +181,17 @@ rec {
      binaries have debug info, and compiler optimisations are
      disabled. */
   keepDebugInfo = stdenv: stdenv //
-    { mkDerivation = args: stdenv.mkDerivation (args // {
+    { mkDerivation = args: (stdenv.mkDerivation args).overrideAttrs (super: {
         dontStrip = true;
-        NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " -ggdb -Og";
+        NIX_CFLAGS_COMPILE = toString (super.NIX_CFLAGS_COMPILE or "") + " -ggdb -Og";
       });
     };
 
 
   /* Modify a stdenv so that it uses the Gold linker. */
   useGoldLinker = stdenv: stdenv //
-    { mkDerivation = args: stdenv.mkDerivation (args // {
-        NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -fuse-ld=gold";
+    { mkDerivation = args: (stdenv.mkDerivation args).overrideAttrs (super: {
+        NIX_CFLAGS_LINK = toString (super.NIX_CFLAGS_LINK or "") + " -fuse-ld=gold";
       });
     };
 
@@ -201,8 +201,8 @@ rec {
 
      WARNING: this breaks purity! */
   impureUseNativeOptimizations = stdenv: stdenv //
-    { mkDerivation = args: stdenv.mkDerivation (args // {
-        NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " -march=native";
+    { mkDerivation = args: (stdenv.mkDerivation args).overrideAttrs (super: {
+        NIX_CFLAGS_COMPILE = toString (super.NIX_CFLAGS_COMPILE or "") + " -march=native";
         NIX_ENFORCE_NO_NATIVE = false;
 
         preferLocalBuild = true;
