From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wezterm: add licenses and install other files
Date: Tue, 15 Dec 2020 18:40:12 +0000
Message-ID: <106976.patch.108473baf4af@nixpkgs.nixlore.dev>
In-Reply-To: <106976@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976/commits/108473baf4af8403238764d4139edf778b8b29a7
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 35b2500c7c97..f297b4ed60ab 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -69,8 +69,16 @@ rustPlatform.buildRustPackage {
   installPhase = ''
     for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
       patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
-      install -D $releaseDir/$artifact -t $out/bin
+      install -Dsm755 $releaseDir/$artifact $out/bin/$artifact
     done
+
+    install -Dm644 assets/shell-integration/* -t $out/etc/profile.d
+    install -Dm644 assets/icon/terminal.png $out/usr/share/icons/hicolor/128x128/apps/org.wezfurlong.wezterm.png
+    install -Dm644 assets/wezterm.desktop $out/usr/share/applications/org.wezfurlong.wezterm.desktop
+    install -Dm644 assets/wezterm.appdata.xml $out/usr/share/metainfo/org.wezfurlong.wezterm.appdata.xml
+    )
+
+    runHook postInstall
   '';
 
   # prevent further changes to the RPATH
@@ -79,7 +87,7 @@ rustPlatform.buildRustPackage {
   meta = with lib; {
     description = "A GPU-accelerated cross-platform terminal emulator and multiplexer written by @wez and implemented in Rust";
     homepage = "https://wezfurlong.org/wezterm";
-    license = licenses.mit;
+    license = with licenses; [ angle mit ofl ];
     maintainers = with maintainers; [ steveej ];
     platforms = platforms.unix;
   };
