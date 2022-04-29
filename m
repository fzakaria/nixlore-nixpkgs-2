From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overgrowth: init at unstable 2022-05-12
Date: Fri, 29 Apr 2022 08:35:51 +0000
Message-ID: <170874.patch.3b4ec09e78e7@nixpkgs.nixlore.dev>
In-Reply-To: <170874@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874/commits/3b4ec09e78e7cb45fe92c58766422da08fc5d10e
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/overgrowth/default.nix | 56 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/games/overgrowth/default.nix

diff --git a/pkgs/games/overgrowth/default.nix b/pkgs/games/overgrowth/default.nix
new file mode 100644
index 000000000000..06be841e850e
--- /dev/null
+++ b/pkgs/games/overgrowth/default.nix
@@ -0,0 +1,56 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, makeDesktopItem, copyDesktopItems
+, libGL, libGLU, SDL2, SDL2_net, gtk2, glib, bzip2
+, openal, libogg, libvorbis, libjpeg, freetype
+, overgrowth-data ? "" }:
+
+stdenv.mkDerivation rec {
+  pname = "overgrowth";
+  version = "unstable-2023-05-17";
+
+  src = fetchFromGitHub {
+    owner = "WolfireGames";
+    repo = pname;
+    rev = "594a2a4f9da0855304ee8cd5335d042f8e954ce1";
+    hash = "sha256-gsVI0eFONfO3fgHpcbAnc1FYS/J3/jWDIUYqs++XfEs=";
+  };
+
+  desktopItems = [ (makeDesktopItem {
+    name = "overgrowth";
+    desktopName = "Overgrowth";
+    icon = "overgrowth";
+    exec = "overgrowth";
+    path = overgrowth-data;
+    categories = [ "Game" ];
+  }) ];
+
+  nativeBuildInputs = [ cmake pkg-config copyDesktopItems ];
+  buildInputs = [
+    libGL libGLU SDL2 SDL2_net gtk2 glib bzip2
+    openal libogg libvorbis libjpeg freetype
+  ];
+
+  cmakeFlags = [
+    "-S../Projects"
+    "-DAUX_DATA=${overgrowth-data}"
+    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${lib.getLib gtk2}/lib/gtk-2.0/include"
+    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${lib.getLib glib}/lib/glib-2.0/include"
+  ];
+  hardeningDisable = [ "format" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D Overgrowth.bin.* $out/bin/overgrowth
+    install -D $src/Projects/OGIcon.png\
+      $out/share/icons/hicolor/1024x1024/apps/overgrowth.png
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Engine of Overgrowth, a rabbit fighting game";
+    homepage = "https://overgrowth.wolfire.com";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.McSinyx ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dfa00a2dcc2..9e19fceff8c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37506,6 +37506,8 @@ with pkgs;
 
   opensoldat = callPackage ../games/opensoldat { };
 
+  overgrowth = callPackage ../games/overgrowth { };
+
   portmod = callPackage ../games/portmod { };
 
   tetrio-desktop = callPackage ../games/tetrio-desktop { };
