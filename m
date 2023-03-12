From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mlterm: update fcitx dependency to fcitx5
Date: Sun, 12 Mar 2023 04:05:16 +0000
Message-ID: <220776.patch.6d951523ad42@nixpkgs.nixlore.dev>
In-Reply-To: <220776@nixpkgs.nixlore.dev>
References: <220776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220776/commits/6d951523ad424c077d60bcd57e9a53bc9dd56e5d
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 817042a7bcf0..d27e5bec1ac8 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -3,7 +3,7 @@
 , harfbuzz #substituting glyphs with opentype fonts
 , fribidi, m17n_lib #bidi and encoding
 , openssl, libssh2 #build-in ssh
-, fcitx, ibus, uim #IME
+, fcitx5, fcitx5-gtk, ibus, uim #IME
 , wrapGAppsHook #color picker in mlconfig
 , Cocoa #Darwin
 }:
@@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
     vte
     m17n_lib
 
-    fcitx
+    fcitx5
+    fcitx5-gtk
     ibus
   ] ++ lib.optionals (stdenv.system != "aarch64-linux") [
     # FIXME Currently broken on aarch64-linux
