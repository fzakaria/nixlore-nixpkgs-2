From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] d1x-rebirth-full: split into by-name package
Date: Sun, 13 Dec 2026 19:19:06 +0000
Message-ID: <601977.patch.f86fb7631142@nixpkgs.nixlore.dev>
In-Reply-To: <601977@nixpkgs.nixlore.dev>
References: <601977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601977/commits/f86fb7631142b603b5b4c52cd3572a5baca46722
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d1/d1x-rebirth-full/package.nix | 33 ++++++++++++++++++++
 pkgs/by-name/dx/dxx-rebirth/full.nix         |  2 --
 pkgs/top-level/all-packages.nix              |  1 -
 3 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/d1/d1x-rebirth-full/package.nix

diff --git a/pkgs/by-name/d1/d1x-rebirth-full/package.nix b/pkgs/by-name/d1/d1x-rebirth-full/package.nix
new file mode 100644
index 000000000000..c86f8aaa0d82
--- /dev/null
+++ b/pkgs/by-name/d1/d1x-rebirth-full/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  dxx-rebirth,
+  descent1-assets,
+}:
+
+stdenv.mkDerivation {
+  pname = "d1x-rebirth-full";
+  inherit (descent1-assets) version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    mkdir -p $out/bin
+
+    makeWrapper ${dxx-rebirth}/bin/d1x-rebirth $out/bin/descent1 \
+      --add-flags "-hogdir ${descent1-assets}/share/games/descent1"
+  '';
+
+  meta = {
+    description = "Descent 1 using the DXX-Rebirth project engine and game assets from GOG";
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
index 9fc8f73a64f3..a2b0c74dee55 100644
--- a/pkgs/by-name/dx/dxx-rebirth/full.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/full.nix
@@ -3,7 +3,6 @@
   stdenv,
   makeWrapper,
   dxx-rebirth,
-  descent1-assets,
   descent2-assets,
 }:
 
@@ -38,6 +37,5 @@ let
 
 in
 {
-  d1x-rebirth-full = generic 1 descent1-assets;
   d2x-rebirth-full = generic 2 descent2-assets;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e55e97e5b571..9531cd4f7908 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8839,7 +8839,6 @@ with pkgs;
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
   inherit (callPackages ../by-name/dx/dxx-rebirth/full.nix { })
-    d1x-rebirth-full
     d2x-rebirth-full
     ;
 
