From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] kicad: use `finalAttrs` instead of `rec`
Date: Tue, 02 May 2023 12:30:27 +0000
Message-ID: <229468.patch.444fe417cacf@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/444fe417cacf8d3a529580032f11236b247dc4e3
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just set up for the next commit; we're using `finalAttrs.finalPackage`
for passthru tests anyways so figured we might as well do this too
---
 .../science/electronics/kicad/default.nix     | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index b53d0d8f62df..a3724eb774f6 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -108,7 +108,7 @@ let
 
   inherit (lib) concatStringsSep flatten optionalString optionals;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
 
   # Common libraries, referenced during runtime, via the wrapper.
   passthru.libraries = callPackages ./libraries.nix { inherit libSrc; };
@@ -121,9 +121,12 @@ stdenv.mkDerivation rec {
   };
 
   inherit pname;
-  version = if (stable) then kicadVersion else builtins.substring 0 10 src.src.rev;
+  version = if (stable)
+    then kicadVersion
+    else builtins.substring 0 10 finalAttrs.src.src.rev
+  ;
 
-  src = base;
+  src = finalAttrs.base;
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
@@ -137,8 +140,8 @@ stdenv.mkDerivation rec {
     [ python.pkgs.wrapPython ];
 
   # We are emulating wrapGAppsHook, along with other variables to the wrapper
-  makeWrapperArgs = with passthru.libraries; [
-    "--prefix XDG_DATA_DIRS : ${base}/share"
+  makeWrapperArgs = with finalAttrs.passthru.libraries; [
+    "--prefix XDG_DATA_DIRS : ${finalAttrs.base}/share"
     "--prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share"
     "--prefix XDG_DATA_DIRS : ${gnome.adwaita-icon-theme}/share"
     "--prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
@@ -168,6 +171,7 @@ stdenv.mkDerivation rec {
   # $out and $program_PYTHONPATH don't exist when makeWrapperArgs gets set?
   installPhase =
     let
+      inherit (finalAttrs) base;
       bin = if stdenv.isDarwin then "*.app/Contents/MacOS" else "bin";
       tools = [ "kicad" "pcbnew" "eeschema" "gerbview" "pcb_calculator" "pl_editor" "bitmap2component" ];
       utils = [ "dxf2idf" "idf2vrml" "idfcyl" "idfrect" "kicad-cli" ];
@@ -195,10 +199,10 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/share
-    ln -s ${base}/share/applications $out/share/applications
-    ln -s ${base}/share/icons $out/share/icons
-    ln -s ${base}/share/mime $out/share/mime
-    ln -s ${base}/share/metainfo $out/share/metainfo
+    ln -s ${finalAttrs.base}/share/applications $out/share/applications
+    ln -s ${finalAttrs.base}/share/icons $out/share/icons
+    ln -s ${finalAttrs.base}/share/mime $out/share/mime
+    ln -s ${finalAttrs.base}/share/metainfo $out/share/metainfo
   '';
 
   # can't run this for each pname
@@ -232,4 +236,4 @@ stdenv.mkDerivation rec {
 
     mainProgram = "kicad";
   };
-}
+})
