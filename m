From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] mame: revert the use of substituteAll to substituteInPlace
Date: Wed, 07 Dec 2022 22:17:52 +0000
Message-ID: <205051.patch.9a7e20255be1@nixpkgs.nixlore.dev>
In-Reply-To: <205051@nixpkgs.nixlore.dev>
References: <205051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205051/commits/9a7e20255be15ce8ac45bf34d906ad7b21e7a725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mame/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index db2dff5f188d..760b9e63d282 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -27,7 +27,6 @@
 , qtbase
 , rapidjson
 , sqlite
-, substituteAll
 , utf8proc
 , which
 , writeScript
@@ -108,12 +107,16 @@ stdenv.mkDerivation rec {
     # by default MAME assumes that paths with stock resources are relative and
     # that you run MAME changing to install directory, so we add absolute paths
     # here
-    (substituteAll {
-      mamePath = "$out/opt/mame";
-      src = ./001-use-absolute-paths.diff;
-    })
+    ./001-use-absolute-paths.diff
   ];
 
+  # Since the bug described in https://github.com/NixOS/nixpkgs/issues/135438,
+  # it is not possible to use substituteAll
+  postPatch = ''
+    substituteInPlace src/emu/emuopts.cpp \
+      --subst-var-by mamePath "$out/opt/mame"
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "MAME";
