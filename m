From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gstreamer plugins good: fix qt support
Date: Sat, 04 Jun 2022 21:33:05 +0000
Message-ID: <176294.patch.985adfdd50ef@nixpkgs.nixlore.dev>
In-Reply-To: <176294@nixpkgs.nixlore.dev>
References: <176294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176294/commits/985adfdd50ef7cb18b20c5a1cdb20e851fb9f56d
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/good/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 2d1144810b3a..18361f15ae80 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -72,7 +72,9 @@ stdenv.mkDerivation rec {
     orc
     libshout
     glib
-  ] ++ lib.optionals stdenv.isLinux [
+  ] ++ lib.optionals qt5Support (with qt5; [
+    qtbase
+  ]) ++ lib.optionals stdenv.isLinux [
     wayland-protocols
   ];
 
