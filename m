From: =?utf-8?q?Fabian_George_Dr=C3=B6ge?= <fabian.g.droege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyper: move desktopItem into mkDerivation
Date: Mon, 02 Aug 2021 08:59:05 +0000
Message-ID: <132395.patch.e4a5e7662673@nixpkgs.nixlore.dev>
In-Reply-To: <132395@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395/commits/e4a5e7662673189207a863c0a1104a0e35ca94d4
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/hyper/default.nix      | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
index 1e9016ffdc5e..ac67073cd11d 100644
--- a/pkgs/applications/terminal-emulators/hyper/default.nix
+++ b/pkgs/applications/terminal-emulators/hyper/default.nix
@@ -12,29 +12,27 @@ let
     at-spi2-atk at-spi2-core libxshmfence libdrm libxkbcommon mesa
   ];
 
-  name = "hyper";
-  desktopItem = makeDesktopItem {
-    type = "Application";
-    name = name;
-    desktopName = "Hyper";
-    genericName = "Hyper Terminal";
-    exec = name;
-    icon = "hyper";
-    categories = "System;TerminalEmulator;";
-  };
-
 in
 stdenv.mkDerivation rec {
-  pname = name;
+  pname = "hyper";
   version = "3.1.1";
 
   src = fetchurl {
     url = "https://github.com/vercel/hyper/releases/download/v${version}/hyper_${version}_amd64.deb";
     sha256 = "0j999z649k63rnr1lpbansaxnkrhrp73jdrdmslgnwbh7z1wsp9p";
   };
-  nativeBuildInputs = [ copyDesktopItems ];
 
-  buildInputs = [ dpkg ];
+  buildInputs = [ copyDesktopItems dpkg ];
+
+  desktopItems = makeDesktopItem {
+    type = "Application";
+    name = pname;
+    desktopName = "Hyper";
+    genericName = "Hyper Terminal";
+    exec = "hyper";
+    icon = "hyper";
+    categories = "System;TerminalEmulator;";
+  };
 
   unpackPhase = ''
     mkdir pkg
@@ -45,13 +43,14 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out/bin"
     mv opt "$out/"
+
     ln -s "$out/opt/Hyper/hyper" "$out/bin/hyper"
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Hyper:\$ORIGIN" "$out/opt/Hyper/hyper"
+
     mv usr/* "$out/"
-    copyDesktopItems ${desktopItem}/share/applications/* $out/share/applications/
-  '';
 
-  desktopItems = [ desktopItem ];
+    copyDesktopItems ${desktopItems}/share/applications/* $out/share/applications/
+  '';
 
   dontPatchELF = true;
   meta = with lib; {
