From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mlterm: enable libvte on darwin
Date: Mon, 10 Apr 2023 07:43:12 +0000
Message-ID: <225548.patch.1c76b01386e7@nixpkgs.nixlore.dev>
In-Reply-To: <225548@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548/commits/1c76b01386e78beac26c95106986c164303f6dbc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index a96ca5c03de6..6045a6da2b28 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation rec {
     gtk3
     harfbuzz
     fribidi
+    vte
   ] ++ lib.optionals (!stdenv.isDarwin) [
     # need linker magic, not adapted for Darwin yet
     openssl
     libssh2
 
     # Not supported on Darwin
-    vte
     m17n_lib
 
     fcitx5
