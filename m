From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mate.atril: Remove file-wide `with lib;`
Date: Sun, 30 Apr 2023 15:04:59 +0000
Message-ID: <229133.patch.38fab35c79d4@nixpkgs.nixlore.dev>
In-Reply-To: <229133@nixpkgs.nixlore.dev>
References: <229133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229133/commits/38fab35c79d4e8e46e5a638cbd426fd81ef29066
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/atril/default.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
index c236cc919d88..8ca835fc1652 100644
--- a/pkgs/desktops/mate/atril/default.nix
+++ b/pkgs/desktops/mate/atril/default.nix
@@ -25,8 +25,6 @@
 , mateUpdateScript
 }:
 
-with lib;
-
 stdenv.mkDerivation rec {
   pname = "atril";
   version = "1.26.0";
@@ -54,18 +52,18 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
     texlive.bin.core # for synctex, used by the pdf back-end
   ]
-  ++ optionals enableDjvu [ djvulibre ]
-  ++ optionals enableEpub [ webkitgtk ]
-  ++ optionals enablePostScript [ libspectre ]
-  ++ optionals enableXps [ libgxps ]
+  ++ lib.optionals enableDjvu [ djvulibre ]
+  ++ lib.optionals enableEpub [ webkitgtk ]
+  ++ lib.optionals enablePostScript [ libspectre ]
+  ++ lib.optionals enableXps [ libgxps ]
   ;
 
   configureFlags = [ ]
-    ++ optionals (enableDjvu) [ "--enable-djvu" ]
-    ++ optionals (enableEpub) [ "--enable-epub" ]
-    ++ optionals (enablePostScript) [ "--enable-ps" ]
-    ++ optionals (enableXps) [ "--enable-xps" ]
-    ++ optionals (enableImages) [ "--enable-pixbuf" ];
+    ++ lib.optionals (enableDjvu) [ "--enable-djvu" ]
+    ++ lib.optionals (enableEpub) [ "--enable-epub" ]
+    ++ lib.optionals (enablePostScript) [ "--enable-ps" ]
+    ++ lib.optionals (enableXps) [ "--enable-xps" ]
+    ++ lib.optionals (enableImages) [ "--enable-pixbuf" ];
 
   env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
