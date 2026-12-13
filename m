From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] descent2-assets: split into by-name package
Date: Sun, 13 Dec 2026 19:19:05 +0000
Message-ID: <601977.patch.e84784295656@nixpkgs.nixlore.dev>
In-Reply-To: <601977@nixpkgs.nixlore.dev>
References: <601977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601977/commits/e847842956562c8bcdbdd6d5e987a627bd2efa1d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/descent2-assets/package.nix | 52 ++++++++++++++++++
 pkgs/by-name/dx/dxx-rebirth/assets.nix      | 60 ---------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 52 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/de/descent2-assets/package.nix
 delete mode 100644 pkgs/by-name/dx/dxx-rebirth/assets.nix

diff --git a/pkgs/by-name/de/descent2-assets/package.nix b/pkgs/by-name/de/descent2-assets/package.nix
new file mode 100644
index 000000000000..be3c01fb500f
--- /dev/null
+++ b/pkgs/by-name/de/descent2-assets/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  requireFile,
+  gogUnpackHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "descent2-assets";
+  version = "2.0.0.7";
+
+  src = requireFile rec {
+    name = "setup_descent12_${finalAttrs.version}.exe";
+    sha256 = "1r1drbfda6czg21f9qqiiwgnkpszxgmcn5bafp5ljddh34swkn3f";
+    message = ''
+      While the Descent 2 game engine is free, the game assets are not.
+
+      Please purchase the game on gog.com and download the Windows installer.
+
+      Once you have downloaded the file, please use the following command and re-run the
+      installation:
+
+      nix-prefetch-url file://$PWD/${name}
+    '';
+  };
+
+  nativeBuildInputs = [ gogUnpackHook ];
+
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{games/descent2-assets,doc/descent2-assets/examples}
+    pushd "app/descent 2"
+    mv dosbox*.conf $out/share/doc/descent2-assets/examples
+    mv *.txt *.pdf  $out/share/doc/descent2-assets
+    cp -r * $out/share/games/descent2
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Descent ${toString finalAttrs.version} assets from GOG";
+    homepage = "https://www.dxx-rebirth.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    hydraPlatforms = [ ];
+  };
+})
diff --git a/pkgs/by-name/dx/dxx-rebirth/assets.nix b/pkgs/by-name/dx/dxx-rebirth/assets.nix
deleted file mode 100644
index 74cf4ef1b494..000000000000
--- a/pkgs/by-name/dx/dxx-rebirth/assets.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  requireFile,
-  gogUnpackHook,
-}:
-
-let
-  generic =
-    ver: source:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "descent${toString ver}-assets";
-      version = "2.0.0.7";
-
-      src = requireFile rec {
-        name = "setup_descent12_${finalAttrs.version}.exe";
-        sha256 = "1r1drbfda6czg21f9qqiiwgnkpszxgmcn5bafp5ljddh34swkn3f";
-        message = ''
-          While the Descent ${toString ver} game engine is free, the game assets are not.
-
-          Please purchase the game on gog.com and download the Windows installer.
-
-          Once you have downloaded the file, please use the following command and re-run the
-          installation:
-
-          nix-prefetch-url file://$PWD/${name}
-        '';
-      };
-
-      nativeBuildInputs = [ gogUnpackHook ];
-
-      dontBuild = true;
-      dontFixup = true;
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out/share/{games/${finalAttrs.pname},doc/${finalAttrs.pname}/examples}
-        pushd "app/${source}"
-        mv dosbox*.conf $out/share/doc/${finalAttrs.pname}/examples
-        mv *.txt *.pdf  $out/share/doc/${finalAttrs.pname}
-        cp -r * $out/share/games/descent${toString ver}
-        popd
-
-        runHook postInstall
-      '';
-
-      meta = {
-        description = "Descent ${toString ver} assets from GOG";
-        homepage = "https://www.dxx-rebirth.com/";
-        license = lib.licenses.unfree;
-        maintainers = with lib.maintainers; [ peterhoeg ];
-        hydraPlatforms = [ ];
-      };
-    });
-
-in
-{
-  descent2-assets = generic 2 "descent 2";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 142480ffb6d5..e55e97e5b571 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8838,10 +8838,6 @@ with pkgs;
 
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
-  inherit (callPackages ../by-name/dx/dxx-rebirth/assets.nix { })
-    descent2-assets
-    ;
-
   inherit (callPackages ../by-name/dx/dxx-rebirth/full.nix { })
     d1x-rebirth-full
     d2x-rebirth-full
