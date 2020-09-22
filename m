From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: install mpv_identify.sh
Date: Tue, 22 Sep 2020 13:11:51 +0000
Message-ID: <98467.patch.1d8fae0b4d45@nixpkgs.nixlore.dev>
In-Reply-To: <98467@nixpkgs.nixlore.dev>
References: <98467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98467/commits/1d8fae0b4d45ea4152ac8d626e590238bbe26649
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is file identification script.
It is used in mc default actions for video files.
---
 pkgs/applications/video/mpv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 697a468f8908..4b7d78303b2f 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -209,6 +209,7 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/share/mpv
     ln -s ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
 
+    cp TOOLS/mpv_identify.sh $out/bin
     cp TOOLS/umpv $out/bin
   '' + optionalString stdenv.isDarwin ''
     mkdir -p $out/Applications
