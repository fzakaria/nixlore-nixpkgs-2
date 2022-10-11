From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Tue, 11 Oct 2022 05:52:55 +0000
Message-ID: <195416.r1136801154@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#pullrequestreview-1136801154
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mepo 1.0 supports multiple menu and geolocation options so should we.  Some new dependencies are also added.  You can start from the following WIP patch of mine:
```diff
From 227f7d61fd0037ea523bf50a016b8c3b371e4334 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Nguy=E1=BB=85n=20Gia=20Phong?= <mcsinyx@disroot.org>
Date: Sat, 8 Oct 2022 23:33:48 +0900
Subject: [PATCH] mepo: 0.4.2 -> 1.0

---
 pkgs/applications/misc/mepo/default.nix | 79 ++++++++++++++++++-------
 pkgs/top-level/all-packages.nix         | 15 ++++-
 2 files changed, 72 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index 1afcd3c3f1a7..7f7197ba1688 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -9,26 +9,39 @@
 , SDL2_gfx
 , SDL2_image
 , SDL2_ttf
+, findutils
 , jq
 , ncurses
 , inconsolata-nerdfont
+, menuChoice
+, bemenu
 , dmenu
 , xdotool
-, bemenu
-, withX11 ? false
+, directfb
+, kbd
+, libGL
+, vis
+, gnome
+, withGpsd ? false, gpsd
+, withGeoclue ? true, geoclue2-with-demo-agent
 }:
 
 let
-  menuInputs = if withX11 then [ dmenu xdotool ] else [ bemenu ];
+  menuInputs = {
+    bemenu = [ bemenu ];
+    dmenu = [ dmenu xdotool ];
+    framebuffer = [ directfb kbd libGL vis ];
+    zenity = [ gnome.zenity ];
+  }.${menuChoice};
 in stdenv.mkDerivation rec {
   pname = "mepo";
-  version = "0.4.2";
+  version = "1.0";
 
   src = fetchFromSourcehut {
     owner = "~mil";
     repo = pname;
     rev = version;
-    hash = "sha256-k6YXaqB3EwbDPlTvijZf10q+IYwt4/MiqGXL495KIcY=";
+    hash = "sha256-x1g81J/p7P0w8MOt5Xsmshg/xSl57hBkweZMlsLLWfM=";
   };
 
   nativeBuildInputs = [ pkg-config zig makeWrapper ];
@@ -53,25 +66,51 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    zig build -Drelease-safe=true -Dcpu=baseline --prefix $out install
+    zig build -Drelease-safe=true -Dcpu=baseline --prefix $bin install
+    install -d $man/share/man/man1
+    $bin/bin/mepo -docman > $man/share/man/man1/mepo.1.gz
 
     runHook postInstall
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/mepo_dl.sh\
-      --suffix PATH : ${lib.makeBinPath [ jq ncurses ]}
-    wrapProgram $out/bin/mepo_ui_helper_menu.sh\
-      --suffix PATH : ${lib.makeBinPath menuInputs}
-    for script in $(grep -l jq out/bin/mepo_ui_menu_*.sh); do
-      wrapProgram $script --suffix PATH : $out/bin:${lib.makeBinPath [ jq ]}
-    done
-    for prog in $out/bin/mepo*; do
-      if [ ! -f $out/bin/.$(basename $prog)-wrapped ]; then
-        wrapProgram $prog --suffix PATH : $out/bin
-      fi
-    done
-  '';
+  postInstall = let
+    inherit (lib) concatStrings makeBinPath optional;
+  in concatStrings ((optional withGeoclue ''
+    substituteInPlace $bin/bin/mepo_ui_menu_user_pin_updater.sh\
+      --replace /usr/libexec ${geoclue2-with-demo-agent}/libexec
+  '') ++ [ ''
+    wrapProgram $bin/bin/mepo_dl.sh\
+      --suffix PATH : ${makeBinPath [ jq ncurses ]}
+    wrapProgram $bin/bin/mepo_ui_central_menu.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ findutils ]}
+    wrapProgram $bin/bin/mepo_ui_helper_menu.sh\
+      --suffix PATH : ${makeBinPath (menuInputs ++ [ findutils ])}
+    wrapProgram $bin/bin/mepo_ui_menu_dbg_queuedownloadinteractive.sh\
+      --suffix PATH : $bin/bin
+    wrapProgram $bin/bin/mepo_ui_menu_pin_editor.sh\
+      --suffix PATH : $bin/bin
+    wrapProgram $bin/bin/mepo_ui_menu_pref_fontsize.sh\
+      --suffix PATH : $bin/bin
+    wrapProgram $bin/bin/mepo_ui_menu_pref_url.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ findutils ]}
+    wrapProgram $bin/bin/mepo_ui_menu_pref_zoom.sh\
+      --suffix PATH : $bin/bin
+    wrapProgram $bin/bin/mepo_ui_menu_reposition_nominatim.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ curl jq ]}
+    wrapProgram $bin/bin/mepo_ui_menu_route_graphhopper.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ curl jq ]}
+    wrapProgram $bin/bin/mepo_ui_menu_route_overpassrelation.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ curl findutils jq ]}
+    wrapProgram $bin/bin/mepo_ui_menu_search_nominatim.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ curl jq ]}
+    wrapProgram $bin/bin/mepo_ui_menu_search_overpass.sh\
+      --suffix PATH : $bin/bin:${makeBinPath [ curl jq ]}
+      wrapProgram $bin/bin/mepo_ui_menu_user_pin_updater.sh\
+      --suffix PATH :\ ${makeBinPath ([ curl jq ] ++ (optional withGpsd gpsd))}
+    wrapProgram $bin/bin/mepo --suffix PATH : $bin/bin
+  '' ]);
+
+  outputs = [ "bin" "out" "man" ];
 
   meta = with lib; {
     description = "Fast, simple, and hackable OSM map viewer";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be4c2b3183c9..b22d4b719fac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29722,8 +29722,19 @@ with pkgs;
 
   merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
 
-  mepo = callPackage ../applications/misc/mepo { };
-  mepo-x11 = callPackage ../applications/misc/mepo { withX11 = true; };
+  mepo-bemenu = callPackage ../applications/misc/mepo {
+    menuChoice = "bemenu";
+  };
+  mepo-dmenu = callPackage ../applications/misc/mepo {
+    menuChoice = "dmenu";
+  };
+  mepo-framebuffer = callPackage ../applications/misc/mepo {
+    menuChoice = "framebuffer";
+  };
+  mepo-zenity = callPackage ../applications/misc/mepo {
+    menuChoice = "zenity";
+  };
+  mepo = mepo-zenity;
 
   meshcentral = callPackage ../tools/admin/meshcentral { };
 
-- 
2.37.3

```
You might want to note in the long description that the gpsd and geoclue services must be enabled for each of it to work.  I couldn't get `geoclue` to function though, even with the following config:
```nix
services.geoclue2 = {
  enable = true;
  appConfig.mepo = {
    isAllowed = true;
    isSystem = true;
  };
};
```
(TBH I can't get gpsd to work either because my laptop does not have a sensor.)
