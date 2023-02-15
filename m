From: "Tal Walter" <talw10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-mozc: Build and install `mozc_emacs_helper`
Date: Wed, 15 Feb 2023 02:48:55 +0000
Message-ID: <216425.patch.7a228c090ad5@nixpkgs.nixlore.dev>
In-Reply-To: <216425@nixpkgs.nixlore.dev>
References: <216425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216425/commits/7a228c090ad51457ef9aa299668bd8de83e62e1b
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like it is done for `/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix`
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
index ac85bb2c40e9..960207aae672 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
@@ -87,7 +87,8 @@ in clangStdenv.mkDerivation rec {
     python build_mozc.py build -c Release \
       server/server.gyp:mozc_server \
       gui/gui.gyp:mozc_tool \
-      unix/fcitx5/fcitx5.gyp:fcitx5-mozc
+      unix/fcitx5/fcitx5.gyp:fcitx5-mozc \
+      unix/emacs/emacs.gyp:mozc_emacs_helper
   '';
 
   installPhase = ''
@@ -101,6 +102,7 @@ in clangStdenv.mkDerivation rec {
     install -d $out/share/fcitx5/inputmethod
     install -d $out/lib/fcitx5
     ../scripts/install_fcitx5
+    install -D -m 755 out_linux/Release/mozc_emacs_helper $out/lib/mozc/mozc_emacs_helper
   '';
 
   meta = with lib; {
