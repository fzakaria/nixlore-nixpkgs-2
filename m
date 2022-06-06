From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xdgmenumaker: add update script
Date: Mon, 06 Jun 2022 15:59:27 +0000
Message-ID: <176568.patch.7be84e3f24f2@nixpkgs.nixlore.dev>
In-Reply-To: <176568@nixpkgs.nixlore.dev>
References: <176568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176568/commits/7be84e3f24f2106c9b68cfbd5369eead96c00258
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xdgmenumaker/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index 12b8b2c67019..5e2b4685e7b1 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -5,6 +5,7 @@
 , python3Packages
 , txt2tags
 , wrapGAppsHook
+, gitUpdater
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -45,6 +46,8 @@ python3Packages.buildPythonApplication rec {
     "DESTDIR="
   ];
 
+  passthru.updateScript = gitUpdater {inherit pname version; };
+
   meta = with lib; {
     description = "Command line tool that generates XDG menus for several window managers";
     homepage = "https://github.com/gapan/xdgmenumaker";
