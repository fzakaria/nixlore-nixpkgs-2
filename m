From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] suil: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:23:55 +0000
Message-ID: <203342.patch.2ead11151a60@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/2ead11151a601daf08b3fefa9cce2add2b3d7b42
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/suil/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/suil/default.nix b/pkgs/development/libraries/audio/suil/default.nix
index ac10472e014e..b80eed82b0b6 100644
--- a/pkgs/development/libraries/audio/suil/default.nix
+++ b/pkgs/development/libraries/audio/suil/default.nix
@@ -1,7 +1,8 @@
 { stdenv, lib, fetchurl, gtk2, lv2, pkg-config, python3, serd, sord, sratom
 , wafHook
-, withQt4 ? true, qt4 ? null
-, withQt5 ? false, qt5 ? null }:
+, withQt4 ? true, qt4
+, withQt5 ? false, qt5
+}:
 
 # I haven't found an XOR operator in nix...
 assert withQt4 || withQt5;
