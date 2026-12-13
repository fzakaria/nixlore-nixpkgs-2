From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] d2x-rebirth-full: split into by-name package
Date: Sun, 13 Dec 2026 19:19:07 +0000
Message-ID: <601977.patch.bf50f6242993@nixpkgs.nixlore.dev>
In-Reply-To: <601977@nixpkgs.nixlore.dev>
References: <601977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601977/commits/bf50f6242993758b75b0f0b5c96c8188cabeb9ea
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2x-rebirth-full/package.nix | 33 ++++++++++++++++
 pkgs/by-name/dx/dxx-rebirth/full.nix         | 41 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 33 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/d2/d2x-rebirth-full/package.nix
 delete mode 100644 pkgs/by-name/dx/dxx-rebirth/full.nix

diff --git a/pkgs/by-name/d2/d2x-rebirth-full/package.nix b/pkgs/by-name/d2/d2x-rebirth-full/package.nix
new file mode 100644
index 000000000000..666c738fffb4
--- /dev/null
+++ b/pkgs/by-name/d2/d2x-rebirth-full/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  dxx-rebirth,
+  descent2-assets,
+}:
+
+stdenv.mkDerivation {
+  pname = "d2x-rebirth-full";
+  inherit (descent2-assets) version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    mkdir -p $out/bin
+
+    makeWrapper ${dxx-rebirth}/bin/d2x-rebirth $out/bin/descent2 \
+      --add-flags "-hogdir ${descent2-assets}/share/games/descent2"
+  '';
+
+  meta = {
+    description = "Descent 2 using the DXX-Rebirth project engine and game assets from GOG";
+    homepage = "https://www.dxx-rebirth.com/";
+    license = with lib.licenses; [
+      free
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = with lib.platforms; linux;
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/by-name/dx/dxx-rebirth/full.nix b/pkgs/by-name/dx/dxx-rebirth/full.nix
deleted file mode 100644
index a2b0c74dee55..000000000000
--- a/pkgs/by-name/dx/dxx-rebirth/full.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  dxx-rebirth,
-  descent2-assets,
-}:
-
-let
-  generic =
-    ver: assets:
-    stdenv.mkDerivation {
-      pname = "d${toString ver}x-rebirth-full";
-      inherit (assets) version;
-
-      nativeBuildInputs = [ makeWrapper ];
-
-      buildCommand = ''
-        mkdir -p $out/bin
-
-        makeWrapper ${dxx-rebirth}/bin/d${toString ver}x-rebirth $out/bin/descent${toString ver} \
-          --add-flags "-hogdir ${assets}/share/games/descent${toString ver}"
-      '';
-
-      meta = {
-        description = "Descent ${toString ver} using the DXX-Rebirth project engine and game assets from GOG";
-        homepage = "https://www.dxx-rebirth.com/";
-        license = with lib.licenses; [
-          free
-          unfree
-        ];
-        maintainers = with lib.maintainers; [ peterhoeg ];
-        platforms = with lib.platforms; linux;
-        hydraPlatforms = [ ];
-      };
-    };
-
-in
-{
-  d2x-rebirth-full = generic 2 descent2-assets;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9531cd4f7908..c09ea831b63d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8838,10 +8838,6 @@ with pkgs;
 
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
-  inherit (callPackages ../by-name/dx/dxx-rebirth/full.nix { })
-    d2x-rebirth-full
-    ;
-
   factorio-utils = callPackage ../by-name/fa/factorio/utils.nix { };
 
   freeciv_sdl2 = freeciv.override {
