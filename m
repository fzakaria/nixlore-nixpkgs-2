From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] wezterm: fix build
Date: Wed, 14 Jun 2023 23:33:40 +0000
Message-ID: <237849.patch.286e9b62090b@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/286e9b62090ba6340088317ac2e57b25ee65277d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/wezterm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index 9743197d8323..e15a50b73967 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -19,11 +19,13 @@
 , xcbutilwm
 , wayland
 , zlib
+, zstd
 , CoreGraphics
 , Cocoa
 , Foundation
 , System
 , libiconv
+, oniguruma
 , UserNotifications
 , nixosTests
 , runCommand
@@ -66,7 +68,9 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     fontconfig
+    oniguruma
     zlib
+    zstd
   ] ++ lib.optionals stdenv.isLinux [
     libX11
     libxcb
