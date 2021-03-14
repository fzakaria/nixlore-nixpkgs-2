From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgsUutils: init
Date: Sun, 14 Mar 2021 02:54:45 +0000
Message-ID: <116274.patch.bace9f322af4@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274/commits/bace9f322af4ec0bedb38b4b3b391eac4694d155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 13 +++++++++----
 pkgs/top-level/stage.nix        | 15 +++++++++++++++
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99be4ebfff12..5923c556ec71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2752,13 +2752,15 @@ with pkgs;
     llvmPackages = llvmPackages_13;
   };
 
-  coreutils = callPackage ../tools/misc/coreutils { };
+  coreutils =
+    if stdenv.hostPlatform.useUutilsCoreutils or false then uutils-coreutils else gnu-coreutils;
+  gnu-coreutils = callPackage ../tools/misc/coreutils { };
 
   # The coreutils above are built with dependencies from
   # bootstrapping. We cannot override it here, because that pulls in
   # openssl from the previous stage as well.
-  coreutils-full = callPackage ../tools/misc/coreutils { minimal = false; };
-  coreutils-prefixed = coreutils.override {
+  coreutils-full = gnu-coreutils.override { minimal = false; };
+  coreutils-prefixed = gnu-coreutils.override {
     withPrefix = true;
     singleBinary = false;
   };
@@ -3025,7 +3027,10 @@ with pkgs;
     inherit (windows) libgnurx;
   };
 
-  findutils = callPackage ../tools/misc/findutils { };
+  findutils = callPackage ../tools/misc/findutils {
+    coreutils =
+      if stdenv.hostPlatform.useUutilsCoreutils or false then uutils-coreutils-minimal else gnu-coreutils;
+  };
 
   bsd-fingerd = bsd-finger.override {
     buildProduct = "daemon";
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 7bca60a4caa5..caf1dd68668f 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -285,6 +285,21 @@ let
       else
         throw "Musl libc only supports 64-bit Linux systems.";
 
+    pkgsUutils =
+      if stdenv.hostPlatform.isLinux && stdenv.buildPlatform.is64bit then
+        nixpkgsFun {
+          overlays = [
+            (self': super': {
+              pkgsUutils = super';
+            })
+          ] ++ overlays;
+          ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
+            config = lib.systems.parse.tripleFromSystem (makeMuslParsedPlatform stdenv.hostPlatform.parsed);
+          };
+        }
+      else
+        throw "uutils only supports 64-bit Linux systems.";
+
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
     pkgsi686Linux =
