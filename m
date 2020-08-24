From: "Maxim Krivchikov" <maxim.krivchikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] netsurf.browser: 3.9 -> 3.10
Date: Mon, 24 Aug 2020 13:27:29 +0000
Message-ID: <96177.patch.dfef4880d65e@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177/commits/dfef4880d65e7c1f7abeab23f118359240dedbe4
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/netsurf/browser/default.nix          | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/netsurf/browser/default.nix b/pkgs/applications/misc/netsurf/browser/default.nix
index f2fdd01215d6..705b0d719b77 100644
--- a/pkgs/applications/misc/netsurf/browser/default.nix
+++ b/pkgs/applications/misc/netsurf/browser/default.nix
@@ -11,6 +11,7 @@
 
 # uilib-specific dependencies
 
+, gtk3 # GTK 3
 , gtk2 # GTK 2
 , SDL  # Framebuffer
 
@@ -31,22 +32,13 @@ in
 stdenv.mkDerivation rec {
 
   pname = "netsurf";
-  version = "3.9";
+  version = "3.10";
 
   src = fetchurl {
     url = "http://download.netsurf-browser.org/netsurf/releases/source/netsurf-${version}-src.tar.gz";
-    sha256 = "1hzcm2s2wh5sapgr000lg63hcdbj6hyajxl43xa1x80kc5piqbyp";
+    sha256 = "0plra64c5xyiw12yx2q13brxsv8apmany97zqa2lcqckw4ll8j1n";
   };
 
-  patches = [
-    # GTK: prefer using curl's intrinsic defaults for CURLOPT_CA*
-    (fetchpatch {
-	  name = "0001-GTK-prefer-using-curl-s-intrinsic-defaults-for-CURLO.patch";
-      url = "http://source.netsurf-browser.org/netsurf.git/patch/?id=87177d8aa109206d131e0d80a2080ce55dab01c7";
-      sha256 = "08bc60pc5k5qpckqv21zgmgszj3rpwskfc84shs8vg92vkimv2ai";
-    })
-  ];
-
   nativeBuildInputs = [
     makeWrapper
     perl
@@ -54,7 +46,7 @@ stdenv.mkDerivation rec {
     pkgconfig
     xxd
   ]
-  ++ optional (uilib == "gtk") wrapGAppsHook
+  ++ optional (uilib == "gtk3" || uilib == "gtk2") wrapGAppsHook
   ;
 
   buildInputs = [ 
@@ -65,12 +57,14 @@ stdenv.mkDerivation rec {
     libutf8proc
   ]
   ++ optionals (uilib == "framebuffer") [ expat SDL ]
-  ++ optional (uilib == "gtk") gtk2
+  ++ optional (uilib == "gtk3") gtk3
+  ++ optional (uilib == "gtk2") gtk2
   ;
 
   preConfigure = ''
     cat <<EOF > Makefile.conf
-    override NETSURF_GTK_RES_PATH  := $out/share/
+    override NETSURF_GTK_RES_PATH  := $out/share/netsurf/
+    override NETSURF_GTK_MAJOR := ${if uilib == "gtk3" then "3" else "2"}
     override NETSURF_USE_GRESOURCE := YES
     EOF
   '';
