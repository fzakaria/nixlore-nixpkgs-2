From: "Elliott Slaughter" <elliottslaughter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] terra: Re-enable x86_64 Darwin build.
Date: Wed, 17 Aug 2022 05:59:12 +0000
Message-ID: <187065.patch.ab637c3fcfe2@nixpkgs.nixlore.dev>
In-Reply-To: <187065@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065/commits/ab637c3fcfe25a16a26054736ec545d117bfee6b
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/terra/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix              | 2 ++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
index f94624fece35..732949f244a1 100644
--- a/pkgs/development/compilers/terra/default.nix
+++ b/pkgs/development/compilers/terra/default.nix
@@ -1,5 +1,7 @@
 { lib, stdenv, fetchFromGitHub, llvmPackages, ncurses, cmake, libxml2
-, symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false }:
+, symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false
+, libobjc, Cocoa, Foundation
+}:
 
 let
   luajitRev = "50936d784474747b4569d988767f1b5bab8bb6d0";
@@ -40,7 +42,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ llvmMerged ncurses libxml2 ] ++ lib.optional enableCUDA cuda;
+  buildInputs = [ llvmMerged ncurses libxml2 ] ++ lib.optionals enableCUDA [ cuda ] ++ lib.optionals stdenv.isDarwin [ libobjc Cocoa Foundation ];
 
   cmakeFlags = [
     "-DHAS_TERRA_VERSION=0"
@@ -80,10 +82,9 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A low-level counterpart to Lua";
     homepage = "https://terralang.org/";
-    platforms = platforms.x86_64 ++ platforms.aarch64;
+    platforms = platforms.x86_64 ++ platforms.linux;
     maintainers = with maintainers; [ jb55 seylerius thoughtpolice elliottslaughter ];
     license = licenses.mit;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8176a6345363..7082c9edef6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14561,6 +14561,8 @@ with pkgs;
 
   terra = callPackage ../development/compilers/terra {
     llvmPackages = llvmPackages_11;
+    inherit (darwin) libobjc;
+    inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
   };
 
   teyjus = callPackage ../development/compilers/teyjus (
