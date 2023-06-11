From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] Revert "libvlc: fix build by providing openssl"
Date: Sun, 11 Jun 2023 19:00:02 +0000
Message-ID: <237233.patch.89ce4d8cac25@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233/commits/89ce4d8cac2502f60d5d82a8189a1feae250538c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 46f30a032e1d83c552e1d50356f0ff4ff596e285.
---
 pkgs/applications/video/vlc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index c8f3a8b0954f..fd263557d48a 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -54,7 +54,6 @@
 , lua5
 , mpeg2dec
 , ncurses
-, openssl
 , perl
 , pkg-config
 , removeReferencesTo
@@ -159,7 +158,6 @@ stdenv.mkDerivation rec {
     libXvMC
     xcbutilkeysyms
   ])
-  ++ optional onlyLibVLC openssl # not sure why
   ++ optional (!stdenv.hostPlatform.isAarch && !onlyLibVLC) live555
   ++ optional jackSupport libjack2
   ++ optionals chromecastSupport [ libmicrodns protobuf ]
