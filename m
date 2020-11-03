From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] treewide: replace pythonPath with requiredPythonModules
Date: Tue, 03 Nov 2020 11:05:30 +0000
Message-ID: <102613.patch.d212ce805183@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/d212ce805183622e9d624f1e15c8cf309c198b4f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are now effectively the same.
---
 pkgs/applications/audio/gtklick/default.nix                 | 2 +-
 pkgs/applications/audio/sonata/default.nix                  | 2 +-
 pkgs/applications/audio/whipper/default.nix                 | 2 +-
 pkgs/applications/graphics/pick-colour-picker/default.nix   | 2 +-
 pkgs/applications/misc/gramps/default.nix                   | 2 +-
 pkgs/applications/misc/multibootusb/default.nix             | 2 +-
 pkgs/applications/misc/raiseorlaunch/default.nix            | 2 +-
 pkgs/applications/misc/xdgmenumaker/default.nix             | 2 +-
 pkgs/applications/networking/p2p/tremc/default.nix          | 2 +-
 pkgs/applications/science/biology/quast/default.nix         | 4 ++--
 pkgs/applications/video/pitivi/default.nix                  | 2 +-
 pkgs/applications/window-managers/qtile/default.nix         | 2 +-
 pkgs/development/python-modules/waitress-django/default.nix | 2 +-
 pkgs/development/tools/documentation/gtk-doc/default.nix    | 2 +-
 pkgs/tools/X11/caffeine-ng/default.nix                      | 2 +-
 pkgs/tools/audio/volctl/default.nix                         | 2 +-
 pkgs/tools/filesystems/ceph/default.nix                     | 2 +-
 pkgs/tools/misc/diffoscope/default.nix                      | 4 ++--
 pkgs/tools/misc/yle-dl/default.nix                          | 2 +-
 pkgs/tools/networking/connman/connman-notify/default.nix    | 2 +-
 pkgs/tools/package-management/nixops/generic.nix            | 2 +-
 pkgs/tools/security/dnsrecon/default.nix                    | 2 +-
 pkgs/tools/security/fail2ban/default.nix                    | 2 +-
 23 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/audio/gtklick/default.nix b/pkgs/applications/audio/gtklick/default.nix
index 15b56168b78b..25c099ef5101 100644
--- a/pkgs/applications/audio/gtklick/default.nix
+++ b/pkgs/applications/audio/gtklick/default.nix
@@ -9,7 +9,7 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "7799d884126ccc818678aed79d58057f8cf3528e9f1be771c3fa5b694d9d0137";
   };
 
-  pythonPath = with pythonPackages; [
+  requiredPythonModules = with pythonPackages; [
     pyliblo
     pyGtkGlade
   ];
diff --git a/pkgs/applications/audio/sonata/default.nix b/pkgs/applications/audio/sonata/default.nix
index cf3f173a096e..59080799c2d5 100644
--- a/pkgs/applications/audio/sonata/default.nix
+++ b/pkgs/applications/audio/sonata/default.nix
@@ -32,7 +32,7 @@ in buildPythonApplication rec {
 
   # The optional tagpy dependency (for editing metadata) is not yet
   # included because it's difficult to build.
-  pythonPath = [
+  requiredPythonModules = [
     dbus-python
     mpd2
     pygobject3
diff --git a/pkgs/applications/audio/whipper/default.nix b/pkgs/applications/audio/whipper/default.nix
index 5cbc9a07b6c7..c1e47ab60078 100644
--- a/pkgs/applications/audio/whipper/default.nix
+++ b/pkgs/applications/audio/whipper/default.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "1c2qldw9vxpvdfh5wl6mfcd7zzz3v8r86ffqll311lcp2zin33dg";
   };
 
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     musicbrainzngs
     mutagen
     pycdio
diff --git a/pkgs/applications/graphics/pick-colour-picker/default.nix b/pkgs/applications/graphics/pick-colour-picker/default.nix
index e34d5a87a478..ccab2a76647e 100644
--- a/pkgs/applications/graphics/pick-colour-picker/default.nix
+++ b/pkgs/applications/graphics/pick-colour-picker/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     wrapGAppsHook
   ];
 
-  pythonPath = [
+  requiredPythonModules = [
     pygobject3
     pycairo
   ];
diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 4315af94f6b6..43cf55aa4053 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -29,7 +29,7 @@ in buildPythonApplication rec {
     sha256 = "1jz1fbjj6byndvir7qxzhd2ryirrd5h2kwndxpp53xdc05z1i8g7";
   };
 
-  pythonPath = with pythonPackages; [ bsddb3 PyICU pygobject3 pycairo ];
+  requiredPythonModules = with pythonPackages; [ bsddb3 PyICU pygobject3 pycairo ];
 
   # Same installPhase as in buildPythonApplication but without --old-and-unmanageble
   # install flag.
diff --git a/pkgs/applications/misc/multibootusb/default.nix b/pkgs/applications/misc/multibootusb/default.nix
index 8f90c7a581d0..14166243837f 100644
--- a/pkgs/applications/misc/multibootusb/default.nix
+++ b/pkgs/applications/misc/multibootusb/default.nix
@@ -58,7 +58,7 @@ python36Packages.buildPythonApplication rec {
   # "Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory"
   doCheck = false;
 
-  pythonPath = [
+  requiredPythonModules = [
     python36Packages.dbus-python
     python36Packages.pyqt5
     python36Packages.pytest-shutil
diff --git a/pkgs/applications/misc/raiseorlaunch/default.nix b/pkgs/applications/misc/raiseorlaunch/default.nix
index 6bbbc671bf86..e7a52464f6b5 100644
--- a/pkgs/applications/misc/raiseorlaunch/default.nix
+++ b/pkgs/applications/misc/raiseorlaunch/default.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = [ python3Packages.setuptools_scm ];
   checkInputs = [ python3Packages.pytest ];
-  pythonPath = with python3Packages; [ i3ipc ];
+  requiredPythonModules = with python3Packages; [ i3ipc ];
 
   meta = with lib; {
     maintainers = with maintainers; [ winpat ];
diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index b4d821e1deb1..c5f73a6edf0f 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     glib
   ];
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     pyxdg
     pygobject3
   ];
diff --git a/pkgs/applications/networking/p2p/tremc/default.nix b/pkgs/applications/networking/p2p/tremc/default.nix
index 485366afe939..b0e0512d22ff 100644
--- a/pkgs/applications/networking/p2p/tremc/default.nix
+++ b/pkgs/applications/networking/p2p/tremc/default.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
     wrapPython
   ];
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     ipy
     pyperclip
   ] ++
diff --git a/pkgs/applications/science/biology/quast/default.nix b/pkgs/applications/science/biology/quast/default.nix
index e3c3ea23c2c0..fbd5d03394a7 100644
--- a/pkgs/applications/science/biology/quast/default.nix
+++ b/pkgs/applications/science/biology/quast/default.nix
@@ -14,11 +14,11 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "13ml8qywbb4cc7wf2x7z5mz1rjqg51ab8wkizwcg4f6c40zgif6d";
   };
 
-  pythonPath = with pythonPackages; [ simplejson joblib setuptools matplotlib ];
+  requiredPythonModules = with pythonPackages; [ simplejson joblib setuptools matplotlib ];
 
   nativeBuildInputs = [ coreutils ];
 
-  buildInputs = [ zlib ] ++ pythonPath;
+  buildInputs = [ zlib ] ++ requiredPythonModules;
 
   dontConfigure = true;
 
diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
index 535913c6f2b2..bc026b43ea47 100644
--- a/pkgs/applications/video/pitivi/default.nix
+++ b/pkgs/applications/video/pitivi/default.nix
@@ -69,7 +69,7 @@ python3Packages.buildPythonApplication rec {
     gst-devtools
   ]);
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     pygobject3
     gst-python
     pyxdg
diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 280ec067658a..f17038a57d75 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -34,7 +34,7 @@ python37Packages.buildPythonApplication rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ glib libxcb cairo pango python37Packages.xcffib ];
 
-  pythonPath = with python37Packages; [
+  requiredPythonModules = with python37Packages; [
     xcffib
     cairocffi-xcffib
     setuptools
diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index e76d1f110296..388c90095d5d 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -5,7 +5,7 @@ buildPythonPackage {
   version = "0.0.0";
 
   src = ./.;
-  pythonPath = [ django waitress ];
+  requiredPythonModules = [ django waitress ];
   doCheck = false;
   meta.description = "A waitress WSGI server serving django";
 }
diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
index d7779540f97d..98c3302089e5 100644
--- a/pkgs/development/tools/documentation/gtk-doc/default.nix
+++ b/pkgs/development/tools/documentation/gtk-doc/default.nix
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
     dblatex
   ];
 
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     pygments # Needed for https://gitlab.gnome.org/GNOME/gtk-doc/blob/GTK_DOC_1_32/meson.build#L42
     (anytree.override { withGraphviz = false; })
     lxml
diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
index 4f709ee9db08..c90d43d98173 100644
--- a/pkgs/tools/X11/caffeine-ng/default.nix
+++ b/pkgs/tools/X11/caffeine-ng/default.nix
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication rec {
     gdk-pixbuf gobject-introspection libnotify gtk3
     python3Packages.setuptools_scm
   ];
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     dbus-python docopt ewmh pygobject3 pyxdg
     setproctitle
   ];
diff --git a/pkgs/tools/audio/volctl/default.nix b/pkgs/tools/audio/volctl/default.nix
index 2a55015be105..228e0995c144 100644
--- a/pkgs/tools/audio/volctl/default.nix
+++ b/pkgs/tools/audio/volctl/default.nix
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication rec {
     libpulseaudio
   ];
 
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     pygobject3
   ];
 
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 2d2c147164c8..2ad0277b84ad 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -155,7 +155,7 @@ in rec {
       optFcgi optExpat optCurl optFuse optLibedit
     ];
 
-    pythonPath = [ ceph-python-env "${placeholder "out"}/${ceph-python-env.sitePackages}" ];
+    requiredPythonModules = [ ceph-python-env "${placeholder "out"}/${ceph-python-env.sitePackages}" ];
 
     preConfigure =''
       substituteInPlace src/common/module.c --replace "/sbin/modinfo"  "modinfo"
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 011c5432089d..c710374c9e21 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication rec {
   # To help figuring out what's missing from the list, run: ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
   #
   # Still missing these tools: docx2txt dumppdf dumpxsb enjarify lipo ocamlobjinfo oggDump otool procyon
-  pythonPath = [
+  requiredPythonModules = [
       binutils-unwrapped bzip2 colordiff coreutils cpio db diffutils
       dtc e2fsprogs file findutils fontforge-fonttools gettext gnutar gzip
       libarchive libcaca lz4 openssl pgpdump sng sqlite squashfsTools unzip xxd
@@ -60,7 +60,7 @@ python3Packages.buildPythonApplication rec {
       hdf5 imagemagick llvm jdk mono odt2txt openssh pdftk poppler_utils qemu R tcpdump wabt
     ] ++ (with python3Packages; [ binwalk guestfs h5py ]));
 
-  checkInputs = with python3Packages; [ pytest ] ++ pythonPath;
+  checkInputs = with python3Packages; [ pytest ] ++ requiredPythonModules;
 
   postInstall = ''
     make -C doc
diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 005287d0f660..8b25d599cc35 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
   requiredPythonModules = with python3Packages; [
     attrs ConfigArgParse ffmpeg_3 future lxml requests
   ];
-  pythonPath = [ rtmpdump php wget ];
+  requiredPythonModules = [ rtmpdump php wget ];
 
   doCheck = false; # tests require network access
   checkInputs = with python3Packages; [ ffmpeg_3 pytest pytestrunner ];
diff --git a/pkgs/tools/networking/connman/connman-notify/default.nix b/pkgs/tools/networking/connman/connman-notify/default.nix
index df72a9474899..9efc6e75cb88 100644
--- a/pkgs/tools/networking/connman/connman-notify/default.nix
+++ b/pkgs/tools/networking/connman/connman-notify/default.nix
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication {
 
   buildInputs = [ glib ];
 
-  pythonPath = with python3Packages; [ dbus-python pygobject3 ];
+  requiredPythonModules = with python3Packages; [ dbus-python pygobject3 ];
 
   strictDeps = false;
 
diff --git a/pkgs/tools/package-management/nixops/generic.nix b/pkgs/tools/package-management/nixops/generic.nix
index 59d139d28847..07871e9c5658 100644
--- a/pkgs/tools/package-management/nixops/generic.nix
+++ b/pkgs/tools/package-management/nixops/generic.nix
@@ -10,7 +10,7 @@ python2Packages.buildPythonApplication {
 
   buildInputs = [ libxslt ];
 
-  pythonPath = with python2Packages;
+  requiredPythonModules = with python2Packages;
     [ prettytable
       boto
       boto3
diff --git a/pkgs/tools/security/dnsrecon/default.nix b/pkgs/tools/security/dnsrecon/default.nix
index 2575636aeca2..f9da6fb6dc3a 100644
--- a/pkgs/tools/security/dnsrecon/default.nix
+++ b/pkgs/tools/security/dnsrecon/default.nix
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
 
   format = "other";
 
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     dns netaddr lxml
   ];
 
diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
index c27f82d70536..9e6d477b1ec8 100644
--- a/pkgs/tools/security/fail2ban/default.nix
+++ b/pkgs/tools/security/fail2ban/default.nix
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication {
     sha256 = "0kqvkxpb72y3kgmxf6g36w67499c6gcd2a9yyblagwx12y05f1sh";
   };
 
-  pythonPath = with python3.pkgs;
+  requiredPythonModules = with python3.pkgs;
     stdenv.lib.optionals stdenv.isLinux [
       systemd
     ];
