From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] vivado: move parts of installPhase into preFixup
Date: Sat, 18 Jul 2020 18:58:13 +0000
Message-ID: <93436.patch.46d4ac8de16b@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/46d4ac8de16bb5b93c780933bdebd300396da9c0
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/vivado/default.nix    | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index 1ebda7881461..9d90e2bf38ac 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -83,7 +83,27 @@ stdenv.mkDerivation rec {
         [[ "''${line}" == *"Execution of Pre/Post Installation Tasks Failed"* ]] && echo "killing installer!" && ((pkill -9 -f "tps/lnx64/jre/bin/java") || true)
         echo ''${line}
     done
+  '';
+
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    ncurses5
+    zlib
+    libuuid
+    libSM
+    libICE
+    libX11
+    libXrender
+    libxcb
+    libXext
+    libXtst
+    libXi
+    glib
+    freetype
+    gtk2
+  ];
 
+  preFixup = ''
     # Patch installed files
     patchShebangs $out/opt/Vivado/$version/bin
     patchShebangs $out/opt/SDK/$version/bin
@@ -120,24 +140,6 @@ stdenv.mkDerivation rec {
     ln -s $out/opt/SDK/$version/bin/xsdk $out/bin/xsdk
   '';
 
-  libPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    ncurses5
-    zlib
-    libuuid
-    libSM
-    libICE
-    libX11
-    libXrender
-    libxcb
-    libXext
-    libXtst
-    libXi
-    glib
-    freetype
-    gtk2
-  ];
-
   meta = with lib; {
     description = "Xilinx Vivado";
     homepage = "https://www.xilinx.com/products/design-tools/vivado.html";
