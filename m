From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] descent1-assets: split into by-name package
Date: Sun, 13 Dec 2026 19:19:04 +0000
Message-ID: <601977.patch.8a90eecce6c3@nixpkgs.nixlore.dev>
In-Reply-To: <601977@nixpkgs.nixlore.dev>
References: <601977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601977/commits/8a90eecce6c3639d3df7848568845f47a2aa2f6a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/descent1-assets/package.nix | 52 +++++++++++++++++++++
 pkgs/by-name/dx/dxx-rebirth/assets.nix      |  1 -
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/de/descent1-assets/package.nix

diff --git a/pkgs/by-name/de/descent1-assets/package.nix b/pkgs/by-name/de/descent1-assets/package.nix
new file mode 100644
index 000000000000..8c8b28e8851a
--- /dev/null
+++ b/pkgs/by-name/de/descent1-assets/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  requireFile,
+  gogUnpackHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "descent1-assets";
+  version = "2.0.0.7";
+
+  src = requireFile rec {
+    name = "setup_descent12_${finalAttrs.version}.exe";
+    sha256 = "1r1drbfda6czg21f9qqiiwgnkpszxgmcn5bafp5ljddh34swkn3f";
+    message = ''
+      While the Descent 1 game engine is free, the game assets are not.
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
+    mkdir -p $out/share/{games/descent1-assets,doc/descent1-assets/examples}
+    pushd "app/descent"
+    mv dosbox*.conf $out/share/doc/descent1-assets/examples
+    mv *.txt *.pdf  $out/share/doc/descent1-assets
+    cp -r * $out/share/games/descent1
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Descent 1 assets from GOG";
+    homepage = "https://www.dxx-rebirth.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    hydraPlatforms = [ ];
+  };
+})
diff --git a/pkgs/by-name/dx/dxx-rebirth/assets.nix b/pkgs/by-name/dx/dxx-rebirth/assets.nix
index 35c2e2b23293..74cf4ef1b494 100644
--- a/pkgs/by-name/dx/dxx-rebirth/assets.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/assets.nix
@@ -56,6 +56,5 @@ let
 
 in
 {
-  descent1-assets = generic 1 "descent";
   descent2-assets = generic 2 "descent 2";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4b7313dd98..142480ffb6d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8839,7 +8839,6 @@ with pkgs;
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
   inherit (callPackages ../by-name/dx/dxx-rebirth/assets.nix { })
-    descent1-assets
     descent2-assets
     ;
 
