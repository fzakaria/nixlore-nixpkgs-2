From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] kicad: fix the wrapped tools on macOS
Date: Tue, 02 May 2023 12:30:29 +0000
Message-ID: <229468.patch.fe4507db01cf@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/fe4507db01cfb0bccebb07e7011824c124a8bd0d
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KiCad macOS build places the tools within the `KiCad.app` bundle and
then exposes top-level symlinks within the bundle. The symlinks appear
to not function correctly; at runtime they look for dylibs two
directories higher than they should (relative path to `argv0`).
---
 .../science/electronics/kicad/default.nix          | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 220185bf0851..70584b6229d4 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -174,7 +174,15 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase =
     let
       inherit (finalAttrs) base;
-      bin = if stdenv.isDarwin then "*.app/Contents/MacOS" else "bin";
+      bin = toolName: if stdenv.isDarwin
+        then if toolName == "kicad"
+          # The macOS build does surface top-level symlinks for all the apps but
+          # because they search for dylibs at a relative path (and don't
+          # `realpath` argv0 first) the symlink'd apps are broken.
+          then "KiCad.app/Contents/MacOS"
+          else "KiCad.app/Contents/Applications/*.app/Contents/MacOS"
+        else "bin"
+      ;
       tools = [ "kicad" "pcbnew" "eeschema" "gerbview" "pcb_calculator" "pl_editor" "bitmap2component" ];
       utils = [ "dxf2idf" "idf2vrml" "idfcyl" "idfrect" "kicad-cli" ];
     in
@@ -186,13 +194,13 @@ stdenv.mkDerivation (finalAttrs: {
 
         # wrap each of the directly usable tools
         (map
-          (tool: "makeWrapper ${base}/${bin}/${tool} $out/bin/${tool} $makeWrapperArgs"
+          (tool: "makeWrapper ${base}/${bin tool}/${tool} $out/bin/${tool} $makeWrapperArgs"
             + optionalString (withScripting) " --set PYTHONPATH \"$program_PYTHONPATH\""
           )
           tools)
 
         # link in the CLI utils
-        (map (util: "ln -s ${base}/${bin}/${util} $out/bin/${util}") utils)
+        (map (util: "ln -s ${base}/${bin "kicad"}/${util} $out/bin/${util}") utils)
 
         "runHook postInstall"
       ])
