From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/47] deepin.deepin-desktop-base: 2019.07.10 -> 2020.07.31
Date: Tue, 07 Jul 2020 19:36:10 +0000
Message-ID: <92625.patch.bc3dfbc476ae@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/bc3dfbc476ae0ae9f2acca5e69ba965c6a61485e
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-desktop-base/default.nix    | 59 +++++++++++--------
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-desktop-base/default.nix b/pkgs/desktops/deepin/deepin-desktop-base/default.nix
index 74fa53b715d0..0df402aa92ae 100644
--- a/pkgs/desktops/deepin/deepin-desktop-base/default.nix
+++ b/pkgs/desktops/deepin/deepin-desktop-base/default.nix
@@ -1,18 +1,18 @@
 { stdenv
 , fetchFromGitHub
-, deepin-wallpapers
 , deepin
+, nixos-icons
 }:
 
 stdenv.mkDerivation rec {
   pname = "deepin-desktop-base";
-  version = "2019.07.10";
+  version = "2020.07.31";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0rs7bjy35k5gc5nbba1cijhdz16zny30lgmcf2ckx1pkdszk2vra";
+    sha256 = "1sk8sy9hbkncmqzi9j93ww6abavx7s1l2k4ix60kmrfx16lpliyx";
   };
 
   nativeBuildInputs = [
@@ -20,46 +20,59 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    deepin-wallpapers
+    nixos-icons
   ];
 
-  # TODO: Fedora recommended dependencies:
-  #   deepin-wallpapers
-  #   plymouth-theme-deepin
-
   postPatch = ''
     searchHardCodedPaths
 
     fixPath $out /etc Makefile
     fixPath $out /usr Makefile
+    fixPath $out /var Makefile
+  '';
 
+  postInstall = ''
     # Remove Deepin distro's lsb-release
+    rm $out/etc/lsb-release
+
     # Don't override systemd timeouts
+    rm -r $out/etc/systemd
+
+    # Remove UOS logo
+    # TODO: Fix reference to uos_logo.svg in share/deepin/dde-desktop-watermask.json
+    rm $out/share/deepin/uos_logo.svg
+
+    # Remove UOS license
+    rm $out/var/uos/os-license
+    rmdir $out/var/uos
+    rmdir $out/var
+
     # Remove apt-specific templates
-    echo ----------------------------------------------------------------
-    echo grep --color=always -E 'lsb-release|systemd|python-apt|backgrounds' Makefile
-    grep --color=always -E 'lsb-release|systemd|python-apt|backgrounds' Makefile
-    echo ----------------------------------------------------------------
-    sed -i -E '/lsb-release|systemd|python-apt|backgrounds/d' Makefile
-  '';
+    rm -r $out/share/python-apt
 
-  postInstall = ''
     # Make a symlink for deepin-version
     ln -s ../lib/deepin/desktop-version $out/etc/deepin-version
+
+    # Install distribution.info
+    cat > $out/share/deepin/distribution.info <<EOF
+    [Distribution]
+    Name=NixOS
+    WebsiteName=nixos.org
+    Website=https://nixos.org
+    Logo=${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg
+    LogoLight=${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg
+    LogoTransparent=${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg
+    EOF
+  '';
+
+  postFixup = ''
+    searchHardCodedPaths $out  # debugging
   '';
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
     description = "Base assets and definitions for Deepin Desktop Environment";
-    # TODO: revise
-    longDescription = ''
-      This package provides some components for Deepin desktop environment.
-      - deepin logo
-      - deepin desktop version
-      - login screen background image
-      - language information
-    '';
     homepage = "https://github.com/linuxdeepin/deepin-desktop-base";
     license = licenses.gpl3;
     platforms = platforms.linux;
