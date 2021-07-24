From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] houdini: remove unnecessary build steps
Date: Sat, 24 Jul 2021 14:14:42 +0000
Message-ID: <131349.patch.83eb83e70e8b@nixpkgs.nixlore.dev>
In-Reply-To: <131349@nixpkgs.nixlore.dev>
References: <131349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131349/commits/83eb83e70e8b05757cd291963e0aa851a6cbc813
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/houdini/default.nix | 4 ----
 pkgs/applications/misc/houdini/runtime.nix | 9 ---------
 2 files changed, 13 deletions(-)

diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
index db06efd6a2a2..3a63883c6989 100644
--- a/pkgs/applications/misc/houdini/default.nix
+++ b/pkgs/applications/misc/houdini/default.nix
@@ -5,10 +5,6 @@ let
 in buildFHSUserEnv {
   name = "houdini-${houdini-runtime.version}";
 
-  extraBuildCommands = ''
-    mkdir -p $out/usr/lib/sesi
-  '';
-
   passthru = {
     unwrapped = houdini-runtime;
   };
diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index 8436b66719f7..fdf50cbe0eec 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -68,15 +68,6 @@ stdenv.mkDerivation rec {
     echo "export LD_LIBRARY_PATH=${ld_library_path}" >> $out/houdini/sbin/app_init.sh
     echo "export QT_XKB_CONFIG_ROOT="${xkeyboardconfig}/share/X11/xkb"" >> $out/houdini/sbin/app_init.sh
   '';
-  postFixup = ''
-    INTERPRETER="$(cat "$NIX_CC"/nix-support/dynamic-linker)"
-    for BIN in $(find $out/bin -type f -executable); do
-      if patchelf $BIN 2>/dev/null ; then
-        echo "Patching ELF $BIN"
-        patchelf --set-interpreter "$INTERPRETER" "$BIN"
-      fi
-    done
-  '';
   meta = {
     description = "3D animation application software";
     homepage = "https://www.sidefx.com";
