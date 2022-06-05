From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gstreamer plugins good: fix qt support
Date: Sun, 05 Jun 2022 08:42:39 +0000
Message-ID: <176345.patch.eb3a8dfa8385@nixpkgs.nixlore.dev>
In-Reply-To: <176345@nixpkgs.nixlore.dev>
References: <176345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176345/commits/eb3a8dfa83851057eccdcac6d5b74e99c2d7d8bf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 985adfdd50ef7cb18b20c5a1cdb20e851fb9f56d)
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
 
