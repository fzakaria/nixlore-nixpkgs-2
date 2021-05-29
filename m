From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix linking errors
Date: Sat, 29 May 2021 06:04:14 +0000
Message-ID: <124850.patch.e2b66794a4a3@nixpkgs.nixlore.dev>
In-Reply-To: <124850@nixpkgs.nixlore.dev>
References: <124850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124850/commits/e2b66794a4a3d2230389f50b1c72b268ff952983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 56a81f21febb..486b092db301 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, makeDesktopItem
 , unzip, libsecret, libXScrnSaver, libxshmfence, wrapGAppsHook
-, gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
+, libxkbcommon, libdrm
+, glib, gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
 , systemd, fontconfig, libdbusmenu, buildFHSUserEnvBubblewrap
 , writeShellScriptBin
 
@@ -14,7 +15,7 @@
 
 let
   inherit (stdenv.hostPlatform) system;
-  unwrapped = stdenv.mkDerivation {
+  unwrapped = stdenv.mkDerivation rec {
 
     inherit pname version src sourceRoot;
 
@@ -62,8 +63,8 @@ let
       '';
     };
 
-    buildInputs = [ libsecret libXScrnSaver libxshmfence ]
-      ++ lib.optionals (!stdenv.isDarwin) ([ gtk2 at-spi2-atk ] ++ atomEnv.packages);
+    buildInputs = [ libsecret libXScrnSaver libxshmfence libxkbcommon ]
+      ++ lib.optionals (!stdenv.isDarwin) ([ gtk2 at-spi2-atk glib ] ++ atomEnv.packages);
 
     runtimeDependencies = lib.optional (stdenv.isLinux) [ (lib.getLib systemd) fontconfig.lib libdbusmenu ];
 
@@ -98,6 +99,15 @@ let
       runHook postInstall
     '';
 
+    # allow for the vendored libraries to be linked
+    # lib/vscode is not a mistake, it's the same path for both vscode and vscodium
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --suffix LD_LIBRARY_PATH : ${placeholder "out"}/lib/vscode
+        --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ libdrm ] ++ buildInputs)}
+      )
+    '';
+
     inherit meta;
   };
 
