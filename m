From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wezterm: switch to patchelf instead of wrapProgram
Date: Sun, 26 Feb 2023 09:42:47 +0000
Message-ID: <218410.patch.168d7d511171@nixpkgs.nixlore.dev>
In-Reply-To: <218410@nixpkgs.nixlore.dev>
References: <218410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218410/commits/168d7d51117141b353c3fac81c51d272e6112238
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/wezterm/default.nix             | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index c054dc7982dd..15a605a32846 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -28,7 +28,6 @@
 , nixosTests
 , runCommand
 , vulkan-loader
-, makeWrapper
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -65,7 +64,6 @@ rustPlatform.buildRustPackage rec {
     ncurses # tic for terminfo
     pkg-config
     python3
-    makeWrapper
   ] ++ lib.optional stdenv.isDarwin perl;
 
   buildInputs = [
@@ -106,13 +104,13 @@ rustPlatform.buildRustPackage rec {
       --zsh assets/shell-completion/zsh
 
     install -Dm644 assets/wezterm-nautilus.py -t $out/share/nautilus-python/extensions
-  '' + lib.optionalString stdenv.isLinux ''
-    wrapProgram $out/bin/wezterm \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   preFixup = lib.optionalString stdenv.isLinux ''
-    patchelf --add-needed "${libGL}/lib/libEGL.so.1" $out/bin/wezterm-gui
+    patchelf \
+      --add-needed "${libGL}/lib/libEGL.so.1" \
+      --add-needed "${vulkan-loader}/lib/libvulkan.so.1" \
+      $out/bin/wezterm-gui
   '' + lib.optionalString stdenv.isDarwin ''
     mkdir -p "$out/Applications"
     OUT_APP="$out/Applications/WezTerm.app"
