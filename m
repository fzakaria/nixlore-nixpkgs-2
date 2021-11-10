From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fcitx: move meta last, fix patches potentially not applying
Date: Wed, 10 Nov 2021 19:59:48 +0000
Message-ID: <145410.patch.7f2b6d43bd80@nixpkgs.nixlore.dev>
In-Reply-To: <145410@nixpkgs.nixlore.dev>
References: <145410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145410/commits/7f2b6d43bd80c9f263146178e7313ab70b72be9d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/fcitx/fcitx-configtool.nix      | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
index ccbec8209e9a..26ab7827e69f 100644
--- a/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
+++ b/pkgs/tools/inputmethods/fcitx/fcitx-configtool.nix
@@ -4,13 +4,6 @@ stdenv.mkDerivation rec {
   pname = "fcitx-configtool";
   version = "0.4.10";
 
-  meta = with lib; {
-    description = "GTK-based config tool for Fcitx";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ cdepillabout ];
-  };
-
   src = fetchurl {
     url = "https://download.fcitx-im.org/fcitx-configtool/fcitx-configtool-${version}.tar.xz";
     sha256 = "1yyi9jhkwn49lx9a47k1zbvwgazv4y4z72gnqgzdpgdzfrlrgi5w";
@@ -20,7 +13,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ fcitx isocodes gtk3 gnome.adwaita-icon-theme ];
 
   # Patch paths to `fcitx-remote`
-  prePatch = ''
+  postPatch = ''
     for f in gtk{3,}/config_widget.c; do
       substituteInPlace $f \
         --replace 'EXEC_PREFIX "/bin/fcitx-remote"' '"${fcitx}/bin/fcitx-remote"'
@@ -31,4 +24,11 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/fcitx-config-gtk3 \
       --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS";
   '';
+
+  meta = with lib; {
+    description = "GTK-based config tool for Fcitx";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ cdepillabout ];
+  };
 }
