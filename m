From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] enlightenment.rage: add update script
Date: Thu, 27 Oct 2022 13:44:21 +0000
Message-ID: <198067.patch.58656772c386@nixpkgs.nixlore.dev>
In-Reply-To: <198067@nixpkgs.nixlore.dev>
References: <198067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198067/commits/58656772c3861c312f378a735f907a35b2664a13
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/rage/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/enlightenment/rage/default.nix b/pkgs/desktops/enlightenment/rage/default.nix
index 7fdc9a5e6634..814887491438 100644
--- a/pkgs/desktops/enlightenment/rage/default.nix
+++ b/pkgs/desktops/enlightenment/rage/default.nix
@@ -7,6 +7,7 @@
 , efl
 , gst_all_1
 , wrapGAppsHook
+, directoryListingUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +35,8 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-libav
   ];
 
+  passthru.updateScript = directoryListingUpdater { };
+
   meta = with lib; {
     description = "Video and audio player along the lines of mplayer";
     homepage = "https://enlightenment.org/";
