From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] xfce.orage: 4.16.0 -> 4.18.0
Date: Wed, 15 Mar 2023 07:41:05 +0000
Message-ID: <221278.patch.45e991cfb55e@nixpkgs.nixlore.dev>
In-Reply-To: <221278@nixpkgs.nixlore.dev>
References: <221278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221278/commits/45e991cfb55e2293618ed92c664016e998ede7bf
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/orage/-/compare/orage-4.16.0...orage-4.18.0

The panel plugin has been removed.
---
 .../xfce/applications/orage/default.nix       | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/orage/default.nix b/pkgs/desktops/xfce/applications/orage/default.nix
index 102f8e9c2128..00c2d5f85d91 100644
--- a/pkgs/desktops/xfce/applications/orage/default.nix
+++ b/pkgs/desktops/xfce/applications/orage/default.nix
@@ -1,44 +1,31 @@
 { lib
 , mkXfceDerivation
-, dbus-glib
 , gtk3
 , libical
 , libnotify
 , libxfce4ui
 , popt
 , tzdata
-, xfce4-panel
-, withPanelPlugin ? true
 }:
 
 mkXfceDerivation {
   category = "apps";
   pname = "orage";
-  version = "4.16.0";
-  odd-unstable = false;
-  sha256 = "sha256-Q2vTjfhbhG7TrkGeU5oVBB+UvrV5QFtl372wgHU4cxw=";
+  version = "4.18.0";
+
+  sha256 = "sha256-vL9zexPbQKPqIzK5UqUIxkE9I7hEupkDOJehMgj2Leo=";
 
   buildInputs = [
-    dbus-glib
     gtk3
     libical
     libnotify
     libxfce4ui
     popt
-  ]
-  ++ lib.optionals withPanelPlugin [
-    xfce4-panel
   ];
 
   postPatch = ''
     substituteInPlace src/parameters.c        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
     substituteInPlace src/tz_zoneinfo_read.c  --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-    substituteInPlace tz_convert/tz_convert.c --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-  '';
-
-  postConfigure = ''
-    # ensure pkgs.libical is used instead of one included in the orage sources
-    rm -rf libical
   '';
 
   meta = with lib; {
