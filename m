From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] powermanga: add desktop entry and darwin app bundle
Date: Sat, 05 Dec 2026 12:19:05 +0000
Message-ID: <597910.patch.bc4dcf34bb4a@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/bc4dcf34bb4abc8a8cbf2eb6147d40f4e4a3ea85
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/powermanga/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 8bed1101b0d7..4c6f2727d623 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  desktopToDarwinBundle,
   SDL2,
   SDL2_mixer,
   unstableGitUpdater,
@@ -36,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
 
   buildInputs = [
@@ -68,9 +72,28 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 powermanga.6 -t $out/share/man/man6
     install -Dm644 man/powermanga.fr.6 $out/share/man/fr/man6/powermanga.6
 
+    install -Dm644 powermanga.desktop -t $out/share/applications
+    install -Dm644 powermanga.xpm -t $out/share/icons/hicolor/32x32/apps
+
     runHook postInstall
   '';
 
+  # desktopToDarwinBundle skips scaling once it finds the 32x32 icon, so give
+  # it every size; point filtering keeps the pixel art sharp
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for size in 16 32 128 256 512; do
+      for scale in 1 2; do
+        [[ $size$scale == 321 ]] && continue
+        dir=''${size}x''${size}
+        [[ $scale == 2 ]] && dir+=@2
+        px=$((size * scale))
+        mkdir -p $out/share/icons/hicolor/$dir/apps
+        magick powermanga.xpm -filter point -resize ''${px}x''${px} \
+          $out/share/icons/hicolor/$dir/apps/powermanga.png
+      done
+    done
+  '';
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
