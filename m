From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wezterm: add vulkan-loader to library path
Date: Sun, 26 Feb 2023 09:42:46 +0000
Message-ID: <218410.patch.ed9376fa1561@nixpkgs.nixlore.dev>
In-Reply-To: <218410@nixpkgs.nixlore.dev>
References: <218410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218410/commits/ed9376fa1561f2f51cfb97b05c02bec6979cad81
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 74de8d070750..c054dc7982dd 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -27,6 +27,8 @@
 , UserNotifications
 , nixosTests
 , runCommand
+, vulkan-loader
+, makeWrapper
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -63,6 +65,7 @@ rustPlatform.buildRustPackage rec {
     ncurses # tic for terminfo
     pkg-config
     python3
+    makeWrapper
   ] ++ lib.optional stdenv.isDarwin perl;
 
   buildInputs = [
@@ -103,6 +106,9 @@ rustPlatform.buildRustPackage rec {
       --zsh assets/shell-completion/zsh
 
     install -Dm644 assets/wezterm-nautilus.py -t $out/share/nautilus-python/extensions
+  '' + lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/wezterm \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   preFixup = lib.optionalString stdenv.isLinux ''
