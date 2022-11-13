From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/78] flutter: Add git and which to PATH
Date: Sun, 13 Nov 2022 13:25:50 +0000
Message-ID: <201027.patch.4196ddbeb5f1@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/4196ddbeb5f1c1f6134a2dfef771c9777be87e86
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/wrapper.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 270eb2cd175a..a8018525332c 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -6,6 +6,8 @@
 , makeWrapper
 , runCommandLocal
 , writeShellScript
+, git
+, which
 , pkg-config
 , atk
 , cairo
@@ -31,6 +33,9 @@ let
     ${flutter}/bin/flutter --no-version-check "$@"
   '';
 
+  # Tools that the Flutter tool depends on.
+  tools = [ git which ];
+
   # Libraries that Flutter apps depend on at runtime.
   appRuntimeDeps = lib.optionals supportsLinuxDesktop [
     atk
@@ -84,7 +89,7 @@ in
   mkdir -p $out/bin
   makeWrapper '${immutableFlutter}' $out/bin/flutter \
     --set-default ANDROID_EMULATOR_USE_SYSTEM_LIBS 1 \
-    --prefix PATH : '${lib.makeBinPath buildTools}' \
+    --prefix PATH : '${lib.makeBinPath (tools ++ buildTools)}' \
     --prefix PKG_CONFIG_PATH : '${builtins.concatStringsSep ":" pkgConfigDirectories}' \
     --prefix LIBRARY_PATH : '${lib.makeLibraryPath appStaticBuildDeps}' \
     --prefix CXXFLAGS "''\t" '${builtins.concatStringsSep " " cppFlags}' \
