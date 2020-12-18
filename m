From: "Samir Hafez" <me@samirhafez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rofi: Add option to symlink dmenu
Date: Fri, 18 Dec 2020 11:05:41 +0000
Message-ID: <107146.patch.a70029f9af70@nixpkgs.nixlore.dev>
In-Reply-To: <107146@nixpkgs.nixlore.dev>
References: <107146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107146/commits/a70029f9af708e4962b44ab2a6652cb0a5a623a7
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rofi has the ability to handle input from scripts designed for `dmenu`. As per the documentation, all it's needed to get this working is a symlink:

> If argv[0] (calling command) is dmenu, rofi will start in dmenu mode. This way it can be used as a drop-in replacement for dmenu. just copy or symlink rofi to dmenu in $PATH.

I'm adding this ability to the Rofi derivation by adding the `symlink-dmenu` bool argument
---
 pkgs/applications/misc/rofi/wrapper.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
index 6115544e79fc..ef54efa8b8b1 100644
--- a/pkgs/applications/misc/rofi/wrapper.nix
+++ b/pkgs/applications/misc/rofi/wrapper.nix
@@ -1,4 +1,4 @@
-{ symlinkJoin, lib, rofi-unwrapped, makeWrapper, wrapGAppsHook, gdk-pixbuf, hicolor-icon-theme, theme ? null, plugins ? [] }:
+{ symlinkJoin, lib, rofi-unwrapped, makeWrapper, wrapGAppsHook, gdk-pixbuf, hicolor-icon-theme, theme ? null, plugins ? [], symlink-dmenu ? false }:
 
 symlinkJoin {
   name = "rofi-${rofi-unwrapped.version}";
@@ -29,6 +29,8 @@ symlinkJoin {
       ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
       ${lib.optionalString (plugins != []) ''--add-flags "-plugin-path $out/lib/rofi"''}
 
+    ${lib.optionalString symlink-dmenu ''ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu''}
+
     rm $out/bin/rofi-theme-selector
     makeWrapper ${rofi-unwrapped}/bin/rofi-theme-selector $out/bin/rofi-theme-selector \
       --prefix XDG_DATA_DIRS : $out/share
