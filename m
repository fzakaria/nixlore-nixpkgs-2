From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 29 Jan 2022 18:53:18 +0000
Message-ID: <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
In-Reply-To: <157304@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304/commits/bee69bbc15aa821267b1b1c73e25679d5d3b418c
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/pinegrow/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
index baca2efaeeca..8ddd0d6a283a 100644
--- a/pkgs/applications/editors/pinegrow/default.nix
+++ b/pkgs/applications/editors/pinegrow/default.nix
@@ -41,9 +41,8 @@ stdenv.mkDerivation rec {
   # Extract and copy executable in $out/bin
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/applications
-    mkdir -p $out/bin
-    mkdir -p $out/opt/bin
+
+    mkdir -p $out/share/applications $out/bin $out/opt/bin
     # we can't unzip it in $out/lib, because nw.js will start with
     # an empty screen. Therefore it will be unzipped in a non-typical
     # folder and symlinked.
@@ -52,13 +51,14 @@ stdenv.mkDerivation rec {
       --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/Pinegrow"'
     mv $out/opt/pinegrow/Pinegrow.desktop $out/share/applications/Pinegrow.desktop
     ln -s $out/opt/pinegrow/PinegrowLibrary $out/bin/Pinegrow
+
     runHook postInstall
   '';
 
   preFixup = ''
-      export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
-      wrapGApp "$out/opt/pinegrow/PinegrowLibrary" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
-    '';
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+    wrapGApp "$out/opt/pinegrow/PinegrowLibrary" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
+  '';
 
   meta = with lib; {
     homepage = "https://pinegrow.com";
