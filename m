From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xdgmenumaker: add update script
Date: Fri, 10 Jun 2022 11:39:36 +0000
Message-ID: <177169.patch.25fb133142c2@nixpkgs.nixlore.dev>
In-Reply-To: <177169@nixpkgs.nixlore.dev>
References: <177169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177169/commits/25fb133142c2950d20b3521032d525fba62ab41e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7be84e3f24f2106c9b68cfbd5369eead96c00258)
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
