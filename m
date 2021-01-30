From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] gerbera: use ffmpeg instead of libav
Date: Sat, 30 Jan 2021 17:36:45 +0000
Message-ID: <111330.patch.9cba0bbf6dc3@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330/commits/9cba0bbf6dc3a8925abd934b744e6f34f6fca1f1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gerbera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
index eba17567d915..7736ed1a0146 100644
--- a/pkgs/servers/gerbera/default.nix
+++ b/pkgs/servers/gerbera/default.nix
@@ -8,7 +8,7 @@
 , enableTaglib ? true, taglib
 , enableLibmagic ? true, file
 , enableLibmatroska ? true, libmatroska, libebml
-, enableAvcodec ? false, libav
+, enableAvcodec ? false, ffmpeg
 , enableLibexif ? true, libexif
 , enableExiv2 ? false, exiv2
 , enableFFmpegThumbnailer ? false, ffmpegthumbnailer
@@ -55,7 +55,7 @@ in stdenv.mkDerivation rec {
   ++ optionals enableTaglib [ taglib ]
   ++ optionals enableLibmagic [ file ]
   ++ optionals enableLibmatroska [ libmatroska libebml ]
-  ++ optionals enableAvcodec [ libav.dev ]
+  ++ optionals enableAvcodec [ ffmpeg.dev ]
   ++ optionals enableLibexif [ libexif ]
   ++ optionals enableExiv2 [ exiv2 ]
   ++ optionals enableInotifyTools [ inotify-tools ]
