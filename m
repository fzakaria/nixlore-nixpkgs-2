From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] treewide: replace pythonPath for non-buildPython* packages
Date: Tue, 03 Nov 2020 11:05:34 +0000
Message-ID: <102613.patch.d89fe1ddc276@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/d89fe1ddc2767d482424354031ce4a413ceb3142
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace pythonPath with requiredPythonModules for non-buildPython*
packages.

In this case, it is just a name of the attribute, and it does not matter
what it is because `wrapPythonProgramsIn` is invoked explicitly.

In a future commit wrapPython hook will be replaced by one that does not
require an explicit invocatoin of `wrapPythonProgramsIn`.
---
 nixos/modules/virtualisation/azure-agent.nix  |  2 +-
 pkgs/applications/audio/carla/default.nix     |  6 ++---
 pkgs/applications/editors/sigil/default.nix   |  2 +-
 pkgs/applications/misc/cura/stable.nix        |  2 +-
 pkgs/applications/misc/neap/default.nix       |  2 +-
 pkgs/applications/misc/phwmon/default.nix     |  2 +-
 pkgs/applications/misc/redshift/default.nix   |  2 +-
 .../instant-messengers/torchat/default.nix    |  2 +-
 .../networking/mailreaders/aerc/default.nix   |  4 ++--
 .../networking/p2p/tribler/default.nix        |  2 +-
 .../science/logic/fast-downward/default.nix   |  4 ++--
 .../science/programming/scyther/default.nix   |  2 +-
 .../robotics/sumorobot-manager/default.nix    |  4 ++--
 .../git-and-tools/cgit/default.nix            |  4 ++--
 .../virtualization/virtinst/default.nix       |  4 ++--
 .../virtualization/xen/generic.nix            |  2 +-
 .../window-managers/openbox/default.nix       |  4 ++--
 pkgs/build-support/rust/fetchCargoTarball.nix |  2 +-
 pkgs/data/themes/cdetheme/default.nix         |  4 ++--
 .../enlightenment/econnman/default.nix        |  2 +-
 .../panel-plugins/xfce4-dockbarx-plugin.nix   |  6 ++---
 pkgs/development/interpreters/python/wrap.sh  | 22 +++++++++----------
 .../interpreters/python/wrapper.nix           |  4 ++--
 .../interpreters/renpy/default.nix            |  2 +-
 pkgs/development/libraries/opencv/3.x.nix     |  2 +-
 pkgs/development/libraries/opencv/4.x.nix     |  2 +-
 pkgs/development/libraries/opencv/default.nix |  2 +-
 .../development/libraries/speechd/default.nix |  2 +-
 pkgs/development/libraries/thrift/0.10.nix    |  2 +-
 pkgs/development/libraries/thrift/default.nix |  2 +-
 .../tools/fusee-launcher/default.nix          |  2 +-
 pkgs/development/tools/glslviewer/default.nix |  2 +-
 .../tools/misc/itstool/default.nix            |  2 +-
 .../development/tools/misc/pwndbg/default.nix |  4 ++--
 pkgs/misc/seafile-shared/default.nix          |  2 +-
 .../misc/vscode-extensions/python/default.nix |  4 ++--
 pkgs/os-specific/linux/bluez/default.nix      |  4 ++--
 pkgs/os-specific/linux/iwd/default.nix        |  2 +-
 pkgs/servers/gpsd/default.nix                 |  4 ++--
 pkgs/servers/mtprotoproxy/default.nix         |  2 +-
 pkgs/servers/neard/default.nix                |  4 ++--
 pkgs/servers/tautulli/default.nix             |  4 ++--
 pkgs/servers/xmpp/pyIRCt/default.nix          |  2 +-
 pkgs/servers/xmpp/pyMAILt/default.nix         |  2 +-
 pkgs/tools/audio/dir2opus/default.nix         |  2 +-
 pkgs/tools/audio/mpdsync/default.nix          |  2 +-
 pkgs/tools/bluetooth/blueberry/default.nix    |  4 ++--
 pkgs/tools/bluetooth/blueman/default.nix      |  8 +++----
 pkgs/tools/graphics/facedetect/default.nix    |  2 +-
 pkgs/tools/misc/svtplay-dl/default.nix        |  4 ++--
 pkgs/tools/security/hash-slinger/default.nix  |  4 ++--
 pkgs/tools/system/throttled/default.nix       |  2 +-
 pkgs/tools/text/yaml-merge/default.nix        |  2 +-
 pkgs/tools/virtualization/mininet/default.nix |  2 +-
 54 files changed, 88 insertions(+), 88 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index e85482af8392..04d842bb4786 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -25,7 +25,7 @@ let
                     utillinux # for (u)mount, fdisk, sfdisk, mkswap
                     parted
                   ];
-    pythonPath = [ pythonPackages.pyasn1 ];
+    requiredPythonModules = [ pythonPackages.pyasn1 ];
 
     configurePhase = false;
     buildPhase = false;
diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 8a566c249917..7d66099b20d9 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation rec {
     python3Packages.wrapPython pkgconfig which wrapQtAppsHook
   ];
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     rdflib pyliblo
   ] ++ optional withFrontend pyqt5;
 
   buildInputs = [
     file liblo alsaLib fluidsynth ffmpeg_3 jack2 libpulseaudio libsndfile
-  ] ++ pythonPath
+  ] ++ requiredPythonModules
     ++ optional withQt qtbase
     ++ optional withGtk2 gtk2
     ++ optional withGtk3 gtk3;
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     # Also sets program_PYTHONPATH and program_PATH variables
     wrapPythonPrograms
-    wrapPythonProgramsIn "$out/share/carla/resources" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/share/carla/resources" "$out $requiredPythonModules"
 
     find "$out/share/carla" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
       patchPythonScript "$f"
diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
index 869c20c1d6c4..77301c6481b0 100644
--- a/pkgs/applications/editors/sigil/default.nix
+++ b/pkgs/applications/editors/sigil/default.nix
@@ -15,7 +15,7 @@ mkDerivation rec {
     sha256 = "02bkyi9xpaxdcivm075y3praxgvfay9z0189gvr6g8yc3ml1miyr";
   };
 
-  pythonPath = with python3Packages; [ lxml ];
+  requiredPythonModules = with python3Packages; [ lxml ];
 
   nativeBuildInputs = [ cmake pkgconfig makeWrapper ];
 
diff --git a/pkgs/applications/misc/cura/stable.nix b/pkgs/applications/misc/cura/stable.nix
index 87d2aba891b6..df6239a1470c 100644
--- a/pkgs/applications/misc/cura/stable.nix
+++ b/pkgs/applications/misc/cura/stable.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   python_deps = with py; [ pyopengl pyserial numpy wxPython30 power setuptools ];
 
-  pythonPath = python_deps;
+  requiredPythonModules = python_deps;
 
   propagatedBuildInputs = python_deps;
 
diff --git a/pkgs/applications/misc/neap/default.nix b/pkgs/applications/misc/neap/default.nix
index 992a3c0248a0..6d7579d33a50 100644
--- a/pkgs/applications/misc/neap/default.nix
+++ b/pkgs/applications/misc/neap/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     python2Packages.python
   ];
 
-  pythonPath = [
+  requiredPythonModules = [
     python2Packages.xlib
     python2Packages.pygtk
   ];
diff --git a/pkgs/applications/misc/phwmon/default.nix b/pkgs/applications/misc/phwmon/default.nix
index 017383a79a2d..a5605476acff 100644
--- a/pkgs/applications/misc/phwmon/default.nix
+++ b/pkgs/applications/misc/phwmon/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ pythonPackages.pygtk pythonPackages.psutil ];
 
-  pythonPath = [ pythonPackages.pygtk pythonPackages.psutil ];
+  requiredPythonModules = [ pythonPackages.pygtk pythonPackages.psutil ];
   
   patchPhase = ''
     substituteInPlace install.sh --replace "/usr/local" "$out"
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 86c787df62aa..1d2d84d9e854 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -55,7 +55,7 @@ let
         ++ stdenv.lib.optional  withAppIndicator libappindicator
         ;
 
-      pythonPath = [ pygobject3 pyxdg ];
+      requiredPythonModules = [ pygobject3 pyxdg ];
 
       preConfigure = "./bootstrap";
 
diff --git a/pkgs/applications/networking/instant-messengers/torchat/default.nix b/pkgs/applications/networking/instant-messengers/torchat/default.nix
index 8231f481ee0d..1787180df122 100644
--- a/pkgs/applications/networking/instant-messengers/torchat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/torchat/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ python unzip wxPython wrapPython ];
-  pythonPath = [ wxPython ];
+  requiredPythonModules = [ wxPython ];
 
   preConfigure = "cd torchat/src; rm portable.txt";
 
diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
index 45d41839a1ca..4a4b153f2812 100644
--- a/pkgs/applications/networking/mailreaders/aerc/default.nix
+++ b/pkgs/applications/networking/mailreaders/aerc/default.nix
@@ -27,7 +27,7 @@ buildGoModule rec {
     ./runtime-sharedir.patch
   ];
 
-  pythonPath = [
+  requiredPythonModules = [
     python3.pkgs.colorama
   ];
 
@@ -42,7 +42,7 @@ buildGoModule rec {
   installPhase = ''
     runHook preInstall
     make PREFIX=$out GOFLAGS="$GOFLAGS -tags=notmuch" install
-    wrapPythonProgramsIn $out/share/aerc/filters "$out $pythonPath"
+    wrapPythonProgramsIn $out/share/aerc/filters "$out $requiredPythonModules"
     runHook postInstall
   '';
 
diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 5cab23ecd710..bb8b0e11d914 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     python3Packages.python
   ];
 
-  pythonPath = [
+  requiredPythonModules = [
     python3Packages.libtorrentRasterbar
     python3Packages.twisted
     python3Packages.netifaces
diff --git a/pkgs/applications/science/logic/fast-downward/default.nix b/pkgs/applications/science/logic/fast-downward/default.nix
index a46542095373..cf6688fffe9c 100644
--- a/pkgs/applications/science/logic/fast-downward/default.nix
+++ b/pkgs/applications/science/logic/fast-downward/default.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation {
     mkdir -p $out/${python3.sitePackages}
     cp -r driver $out/${python3.sitePackages}
 
-    wrapPythonProgramsIn $out/bin "$out $pythonPath"
-    wrapPythonProgramsIn $out/libexec/fast-downward/translate "$out $pythonPath"
+    wrapPythonProgramsIn $out/bin "$out $requiredPythonModules"
+    wrapPythonProgramsIn $out/libexec/fast-downward/translate "$out $requiredPythonModules"
     # Because fast-downward calls `python translate.py` we need to return wrapped scripts back.
     for i in $out/libexec/fast-downward/translate/.*-wrapped; do
       name="$(basename "$i")"
diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
index ca6b57de611d..969eb6673ce5 100644
--- a/pkgs/applications/science/programming/scyther/default.nix
+++ b/pkgs/applications/science/programming/scyther/default.nix
@@ -56,7 +56,7 @@ let
     '';
 
     postFixup = ''
-      wrapPythonProgramsIn "$out/gui" "$out $pythonPath"
+      wrapPythonProgramsIn "$out/gui" "$out $requiredPythonModules"
     '';
 
     doInstallCheck = true;
diff --git a/pkgs/applications/science/robotics/sumorobot-manager/default.nix b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
index 68b91dafb736..f973f41903a0 100644
--- a/pkgs/applications/science/robotics/sumorobot-manager/default.nix
+++ b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ python3 ];
-  pythonPath = [
+  requiredPythonModules = [
     pyqt5 pyserial
   ];
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     patchShebangs $out/opt/sumorobot-manager/main.py
-    wrapPythonProgramsIn "$out/opt" "$pythonPath"
+    wrapPythonProgramsIn "$out/opt" "$requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/version-management/git-and-tools/cgit/default.nix b/pkgs/applications/version-management/git-and-tools/cgit/default.nix
index 8debc642b457..32ab25b54357 100644
--- a/pkgs/applications/version-management/git-and-tools/cgit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/cgit/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     openssl zlib asciidoc libxml2 libxslt docbook_xsl luajit
   ];
-  pythonPath = [ pygments markdown ];
+  requiredPythonModules = [ pygments markdown ];
 
   postPatch = ''
     sed -e 's|"gzip"|"${gzip}/bin/gzip"|' \
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/share/man/man5"
     cp cgitrc.5 "$out/share/man/man5"
 
-    wrapPythonProgramsIn "$out/lib/cgit/filters" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/lib/cgit/filters" "$out $requiredPythonModules"
 
     for script in $out/lib/cgit/filters/*.sh $out/lib/cgit/filters/html-converters/txt2html; do
       wrapProgram $script --prefix PATH : '${stdenv.lib.makeBinPath [ coreutils gnused ]}'
diff --git a/pkgs/applications/virtualization/virtinst/default.nix b/pkgs/applications/virtualization/virtinst/default.nix
index 4d8987d6ed78..176b26f29ad7 100644
--- a/pkgs/applications/virtualization/virtinst/default.nix
+++ b/pkgs/applications/virtualization/virtinst/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "175laiy49dni8hzi0cn14bbsdsigvgr9h6d9z2bcvbpa29spldvf";
   };
 
-  pythonPath = with python2Packages;
+  requiredPythonModules = with python2Packages;
     [ setuptools eventlet greenlet gflags netaddr carrot routes
       PasteDeploy m2crypto ipy twisted
       distutils_extra simplejson cheetah lockfile httplib2
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       python2Packages.wrapPython
       python2Packages.mox
       intltool
-    ] ++ pythonPath;
+    ] ++ requiredPythonModules;
 
   buildPhase = "python setup.py build";
 
diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
index 854debc458a3..5fcb85dcce19 100644
--- a/pkgs/applications/virtualization/xen/generic.nix
+++ b/pkgs/applications/virtualization/xen/generic.nix
@@ -214,7 +214,7 @@ stdenv.mkDerivation (rec {
 
     wrapPythonPrograms
     # We also need to wrap pygrub, which lies in lib
-    wrapPythonProgramsIn "$out/lib" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/lib" "$out $requiredPythonModules"
 
     shopt -s extglob
     for i in $out/etc/xen/scripts/!(*.sh); do
diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
index 39329e8004c5..dd2e3155fef4 100644
--- a/pkgs/applications/window-managers/openbox/default.nix
+++ b/pkgs/applications/window-managers/openbox/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     pango imlib2
   ];
 
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     pyxdg
   ];
 
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     wrapProgram "$out/bin/openbox-session" --prefix XDG_DATA_DIRS : "$out/share"
     wrapProgram "$out/bin/openbox-gnome-session" --prefix XDG_DATA_DIRS : "$out/share"
     wrapProgram "$out/bin/openbox-kde-session" --prefix XDG_DATA_DIRS : "$out/share"
-    wrapPythonProgramsIn "$out/libexec" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/libexec" "$out $requiredPythonModules"
   '';
 
   meta = {
diff --git a/pkgs/build-support/rust/fetchCargoTarball.nix b/pkgs/build-support/rust/fetchCargoTarball.nix
index dff5d99da9eb..2f860700ab53 100644
--- a/pkgs/build-support/rust/fetchCargoTarball.nix
+++ b/pkgs/build-support/rust/fetchCargoTarball.nix
@@ -5,7 +5,7 @@ let cargo-vendor-normalise = stdenv.mkDerivation {
   nativeBuildInputs = [ python3.pkgs.wrapPython ];
   dontUnpack = true;
   installPhase = "install -D $src $out/bin/cargo-vendor-normalise";
-  pythonPath = [ python3.pkgs.toml ];
+  requiredPythonModules = [ python3.pkgs.toml ];
   postFixup = "wrapPythonPrograms";
   doInstallCheck = true;
   installCheckPhase = ''
diff --git a/pkgs/data/themes/cdetheme/default.nix b/pkgs/data/themes/cdetheme/default.nix
index ae7386047517..14a31f6e356d 100644
--- a/pkgs/data/themes/cdetheme/default.nix
+++ b/pkgs/data/themes/cdetheme/default.nix
@@ -13,14 +13,14 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  pythonPath = with python2Packages; [ pyqt4 pillow pyxdg pyyaml ];
+  requiredPythonModules = with python2Packages; [ pyqt4 pillow pyxdg pyyaml ];
   nativeBuildInputs = with python2Packages; [ python wrapPython ];
 
   installPhase = ''
     mkdir -p $out/share/themes
     cp -r cdetheme $out/share/themes
     patchShebangs $out/share/themes/cdetheme/scripts/switchtheme
-    wrapPythonProgramsIn "$out/share/themes/cdetheme/scripts" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/share/themes/cdetheme/scripts" "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/desktops/enlightenment/econnman/default.nix b/pkgs/desktops/enlightenment/econnman/default.nix
index 1979b4518a70..61c0cc553552 100644
--- a/pkgs/desktops/enlightenment/econnman/default.nix
+++ b/pkgs/desktops/enlightenment/econnman/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ efl python3Packages.python dbus ];
 
-  pythonPath = [ python3Packages.pythonefl python3Packages.dbus-python ];
+  requiredPythonModules = [ python3Packages.pythonefl python3Packages.dbus-python ];
 
   postInstall = ''
     wrapPythonPrograms
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix
index 673b0a24fb61..9cfeb76d9151 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix
@@ -14,12 +14,12 @@ stdenv.mkDerivation rec {
     sha256 = "1f75iwlshnif60x0qqdqw5ffng2m4f4zp0ijkrbjz83wm73nsxfx";
   };
 
-  pythonPath = [ dockbarx ];
+  requiredPythonModules = [ dockbarx ];
 
   nativeBuildInputs = [ pkgconfig wafHook ];
   buildInputs = [ python2 vala_0_46 gtk2 pythonPackages.wrapPython ]
     ++ (with xfce; [ libxfce4util xfce4-panel xfconf xfce4-dev-tools ])
-    ++ pythonPath;
+    ++ requiredPythonModules;
 
   postPatch = ''
     substituteInPlace wscript           --replace /usr/share/            "\''${PREFIX}/share/"
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    wrapPythonProgramsIn "$out/share/xfce4/panel/plugins" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/share/xfce4/panel/plugins" "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index 8819f8628ca1..70ccb1c7cb5f 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -1,24 +1,24 @@
-# Wrapper around wrapPythonProgramsIn, below. The $pythonPath
+# Wrapper around wrapPythonProgramsIn, below. The $requiredPythonModules
 # variable is passed in from the buildPythonPackage function.
 wrapPythonPrograms() {
-    wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/bin" "$out $requiredPythonModules"
 }
 
 # Builds environment variables like PYTHONPATH and PATH walking through closure
 # of dependencies.
 buildPythonPath() {
-    local pythonPath="$1"
+    local requiredPythonModules="$1"
     local path
 
     # Create an empty table of python paths (see doc on _addToPythonPath
     # for how this is used). Build up the program_PATH and program_PYTHONPATH
     # variables.
-    declare -A pythonPathsSeen=()
+    declare -A requiredPythonModulessSeen=()
     program_PYTHONPATH=
     program_PATH=
-    pythonPathsSeen["@pythonHost@"]=1
+    requiredPythonModulessSeen["@pythonHost@"]=1
     addToSearchPath program_PATH @pythonHost@/bin
-    for path in $pythonPath; do
+    for path in $requiredPythonModules; do
         _addToPythonPath $path
     done
 }
@@ -41,10 +41,10 @@ patchPythonScript() {
 # suffix).
 wrapPythonProgramsIn() {
     local dir="$1"
-    local pythonPath="$2"
+    local requiredPythonModules="$2"
     local f
 
-    buildPythonPath "$pythonPath"
+    buildPythonPath "$requiredPythonModules"
 
     # Find all regular files in the output directory that are executable.
     if [ -d "$dir" ]; then
@@ -101,12 +101,12 @@ wrapPythonProgramsIn() {
 # Adds the lib and bin directories to the PYTHONPATH and PATH variables,
 # respectively. Recurses on any paths declared in
 # `propagated-build-inputs`, while avoiding duplicating paths by
-# flagging the directories it has visited in `pythonPathsSeen`.
+# flagging the directories it has visited in `requiredPythonModulessSeen`.
 _addToPythonPath() {
     local dir="$1"
     # Stop if we've already visited here.
-    if [ -n "${pythonPathsSeen[$dir]}" ]; then return; fi
-    pythonPathsSeen[$dir]=1
+    if [ -n "${requiredPythonModulessSeen[$dir]}" ]; then return; fi
+    requiredPythonModulessSeen[$dir]=1
     # addToSearchPath is defined in stdenv/generic/setup.sh. It will have
     # the effect of calling `export program_X=$dir/...:$program_X`.
     addToSearchPath program_PYTHONPATH $dir/@sitePackages@
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 341b7a75e16a..206c2ee03105 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -13,7 +13,7 @@
 let
   env = let
     paths = computeRequiredPythonModules (extraLibs ++ [ python ] ) ;
-    pythonPath = "${placeholder "out"}/${python.sitePackages}";
+    requiredPythonModules = "${placeholder "out"}/${python.sitePackages}";
     pythonExecutable = "${placeholder "out"}/bin/${python.executable}";
   in buildEnv {
     name = "${python.name}-env";
@@ -37,7 +37,7 @@ let
             if [ -f "$prg" ]; then
               rm -f "$out/bin/$prg"
               if [ -x "$prg" ]; then
-                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${if permitUserSite then "" else ''--set PYTHONNOUSERSITE "true"''} ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
+                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${requiredPythonModules} ${if permitUserSite then "" else ''--set PYTHONNOUSERSITE "true"''} ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
               fi
             fi
           done
diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
index 41cf4c221c6a..8403fb5744be 100644
--- a/pkgs/development/interpreters/renpy/default.nix
+++ b/pkgs/development/interpreters/renpy/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     SDL2 libpng ffmpeg_3 freetype glew libGLU libGL fribidi zlib pygame_sdl2 glib
   ];
 
-  pythonPath = [ pygame_sdl2 tkinter ];
+  requiredPythonModules = [ pygame_sdl2 tkinter ];
 
   RENPY_DEPS_INSTALL = stdenv.lib.concatStringsSep "::" (map (path: path) [
     SDL2 SDL2.dev libpng ffmpeg_3 ffmpeg_3.out freetype glew.dev glew.out libGLU libGL fribidi zlib
diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 2ad2d016c9fd..26016fe54d13 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -269,7 +269,7 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "bindnow" "relro" ];
 
-  passthru = lib.optionalAttrs enablePython { pythonPath = []; };
+  passthru = lib.optionalAttrs enablePython { requiredPythonModules = []; };
 
   meta = with stdenv.lib; {
     description = "Open Computer Vision Library with more than 500 algorithms";
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index adeab6b44948..52c754a74b9c 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -284,7 +284,7 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "bindnow" "relro" ];
 
-  passthru = lib.optionalAttrs enablePython { pythonPath = []; };
+  passthru = lib.optionalAttrs enablePython { requiredPythonModules = []; };
 
   meta = with stdenv.lib; {
     description = "Open Computer Vision Library with more than 500 algorithms";
diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
index 0749ec9e7f30..c0c746d3be46 100644
--- a/pkgs/development/libraries/opencv/default.nix
+++ b/pkgs/development/libraries/opencv/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
     sed -i $dev/lib/pkgconfig/opencv.pc -e "s|includedir_new=.*|includedir_new=$dev/include|"
   '';
 
-  passthru = lib.optionalAttrs enablePython { pythonPath = []; };
+  passthru = lib.optionalAttrs enablePython { requiredPythonModules = []; };
 
   meta = with stdenv.lib; {
     description = "Open Computer Vision Library with more than 500 algorithms";
diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
index fbf399cb246e..2ecc2a1b9eb0 100644
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -83,7 +83,7 @@ in stdenv.mkDerivation rec {
     # ++ optional withIvona libdumbtts
   ;
 
-  pythonPath = [ pyxdg ];
+  requiredPythonModules = [ pyxdg ];
 
   configureFlags = [
     # Audio method falls back from left to right.
diff --git a/pkgs/development/libraries/thrift/0.10.nix b/pkgs/development/libraries/thrift/0.10.nix
index d626673a227a..ce373204fbe6 100644
--- a/pkgs/development/libraries/thrift/0.10.nix
+++ b/pkgs/development/libraries/thrift/0.10.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   # Workaround to make the python wrapper not drop this package:
   # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
-  pythonPath = [];
+  requiredPythonModules = [];
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
index 1879cac96c18..c30bc44f5163 100644
--- a/pkgs/development/libraries/thrift/default.nix
+++ b/pkgs/development/libraries/thrift/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   # Workaround to make the python wrapper not drop this package:
   # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
-  pythonPath = [];
+  requiredPythonModules = [];
 
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [ boost zlib libevent openssl python bison flex ]
diff --git a/pkgs/development/tools/fusee-launcher/default.nix b/pkgs/development/tools/fusee-launcher/default.nix
index 077dc8b87f99..e305490a9c52 100644
--- a/pkgs/development/tools/fusee-launcher/default.nix
+++ b/pkgs/development/tools/fusee-launcher/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkgsCross.arm-embedded.buildPackages.gcc makeWrapper python3Packages.wrapPython ];
   buildInputs = [ python3 python3Packages.pyusb ];
-  pythonPath = with python3Packages; [ pyusb ];
+  requiredPythonModules = with python3Packages; [ pyusb ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/Cease-and-DeSwitch/fusee-launcher";
diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
index 84b3d2a6b1ee..cbcbd9ca46a5 100644
--- a/pkgs/development/tools/glslviewer/default.nix
+++ b/pkgs/development/tools/glslviewer/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     libXi libX11
   ] ++ (with python3Packages; [ python setuptools wrapPython ])
     ++ stdenv.lib.optional stdenv.isDarwin Cocoa;
-  pythonPath = with python3Packages; [ pyyaml requests ];
+  requiredPythonModules = with python3Packages; [ pyyaml requests ];
 
   # Makefile has /usr/local/bin hard-coded for 'make install'
   preConfigure = ''
diff --git a/pkgs/development/tools/misc/itstool/default.nix b/pkgs/development/tools/misc/itstool/default.nix
index d46256f039aa..3db8ad5dce6d 100644
--- a/pkgs/development/tools/misc/itstool/default.nix
+++ b/pkgs/development/tools/misc/itstool/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "1acjgf8zlyk7qckdk19iqaca4jcmywd7vxjbcs1mm6kaf8icqcv2";
   };
 
-  pythonPath = [ python3.pkgs.libxml2 ];
+  requiredPythonModules = [ python3.pkgs.libxml2 ];
   buildInputs = [ python3 python3.pkgs.libxml2 ];
   nativeBuildInputs = [ python3.pkgs.wrapPython ];
 
diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
index f9d792d185f8..7c39df257f7d 100644
--- a/pkgs/development/tools/misc/pwndbg/default.nix
+++ b/pkgs/development/tools/misc/pwndbg/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  pythonPath = with python3.pkgs; makePythonPath [
+  requiredPythonModules = with python3.pkgs; makePythonPath [
     future
     isort
     psutil
@@ -39,7 +39,7 @@ in stdenv.mkDerivation rec {
     chmod +x $out/share/pwndbg/gdbinit.py
     makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
       --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
-      --set NIX_PYTHONPATH ${pythonPath}
+      --set NIX_PYTHONPATH ${requiredPythonModules}
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
index 21a89e5f5f2e..7c0996a9a422 100644
--- a/pkgs/misc/seafile-shared/default.nix
+++ b/pkgs/misc/seafile-shared/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     "--disable-console"
   ];
 
-  pythonPath = with python2.pkgs; [
+  requiredPythonModules = with python2.pkgs; [
     future
     libsearpc
   ];
diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 1d86f82d278f..88206e81e422 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -63,12 +63,12 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
     python3.pkgs.wrapPython
   ];
 
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     setuptools
   ];
 
   postPatch = ''
-    # Patch `packages.json` so that nix's *python* is used as default value for `python.pythonPath`.
+    # Patch `packages.json` so that nix's *python* is used as default value for `python.requiredPythonModules`.
     substituteInPlace "./package.json" \
       --replace "\"default\": \"python\"" "\"default\": \"${pythonDefaultsTo}\""
 
diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
index 8e110fb13ace..d396e6642edb 100644
--- a/pkgs/os-specific/linux/bluez/default.nix
+++ b/pkgs/os-specific/linux/bluez/default.nix
@@ -12,7 +12,7 @@
 , systemd
 , udev
 }: let
-  pythonPath = with python3.pkgs; [
+  requiredPythonModules = with python3.pkgs; [
     dbus-python
     pygobject3
     recursivePthLoader
@@ -92,7 +92,7 @@ in stdenv.mkDerivation rec {
       ln -s ../test/$a $test/bin/bluez-$a
     done
     popd
-    wrapPythonProgramsIn $test/test "$test/test ${toString pythonPath}"
+    wrapPythonProgramsIn $test/test "$test/test ${toString requiredPythonModules}"
   '' + ''
     # for bluez4 compatibility for NixOS
     mkdir $out/sbin
diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
index adf37a1b71b6..a9de06eed1f4 100644
--- a/pkgs/os-specific/linux/iwd/default.nix
+++ b/pkgs/os-specific/linux/iwd/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   checkInputs = [ openssl ];
 
-  pythonPath = [
+  requiredPythonModules = [
     python3Packages.dbus-python
     python3Packages.pygobject3
   ];
diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
index 5f9beb4b8348..8e9b38ac748b 100644
--- a/pkgs/servers/gpsd/default.nix
+++ b/pkgs/servers/gpsd/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     libxslt libusb1 pps-tools
   ];
 
-  pythonPath = [
+  requiredPythonModules = [
     python2Packages.pygobject2
     python2Packages.pygtk
   ];
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   installTargets = [ "install" "udev-install" ];
 
   postFixup = ''
-    wrapPythonProgramsIn $out/bin "$out $pythonPath"
+    wrapPythonProgramsIn $out/bin "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/mtprotoproxy/default.nix b/pkgs/servers/mtprotoproxy/default.nix
index 9faa7ec56bf2..20d63fd33cd9 100644
--- a/pkgs/servers/mtprotoproxy/default.nix
+++ b/pkgs/servers/mtprotoproxy/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ wrapPython ];
-  pythonPath = [ pyaes pycrypto uvloop ];
+  requiredPythonModules = [ pyaes pycrypto uvloop ];
 
   installPhase = ''
     install -Dm755 mtprotoproxy.py $out/bin/mtprotoproxy
diff --git a/pkgs/servers/neard/default.nix b/pkgs/servers/neard/default.nix
index 3b360e308b57..083a5c2c7e53 100644
--- a/pkgs/servers/neard/default.nix
+++ b/pkgs/servers/neard/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ systemd glib dbus libnl pythonPackages.python pythonPackages.wrapPython ];
-  pythonPath = [ pythonPackages.pygobject2 pythonPackages.dbus-python pythonPackages.pygtk ];
+  requiredPythonModules = [ pythonPackages.pygobject2 pythonPackages.dbus-python pythonPackages.pygtk ];
 
   configureFlags = [ "--disable-debug" "--enable-tools" "--enable-ese" "--with-systemdsystemunitdir=$out/lib/systemd/system" ];
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     # INFO: the config option "--enable-test" would copy the apps to $out/lib/neard/test/ instead
     install -d $out/lib/neard
     install -m 0755 test/* $out/lib/neard/
-    wrapPythonProgramsIn $out/lib/neard "$out $pythonPath"
+    wrapPythonProgramsIn $out/lib/neard "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
index 1fbf94beb18b..10a40afc8417 100644
--- a/pkgs/servers/tautulli/default.nix
+++ b/pkgs/servers/tautulli/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   version = "2.2.4";
   pname = "Tautulli";
 
-  pythonPath = [ python.pkgs.setuptools ];
+  requiredPythonModules = [ python.pkgs.setuptools ];
   buildInputs = [ python.pkgs.setuptools ];
   nativeBuildInputs = [ python.pkgs.wrapPython ];
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     # Creat backwards compatibility symlink to bin/plexpy
     ln -s $out/bin/tautulli $out/bin/plexpy
 
-    wrapPythonProgramsIn "$out" "$out $pythonPath"
+    wrapPythonProgramsIn "$out" "$out $requiredPythonModules"
   '';
 
   meta  = with stdenv.lib; {
diff --git a/pkgs/servers/xmpp/pyIRCt/default.nix b/pkgs/servers/xmpp/pyIRCt/default.nix
index 7db8ec3b6049..8777916ceb80 100644
--- a/pkgs/servers/xmpp/pyIRCt/default.nix
+++ b/pkgs/servers/xmpp/pyIRCt/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pythonPackages.wrapPython ];
 
-  pythonPath = [
+  requiredPythonModules = [
     xmpppy pythonIRClib
   ];
 
diff --git a/pkgs/servers/xmpp/pyMAILt/default.nix b/pkgs/servers/xmpp/pyMAILt/default.nix
index 0c85f322f487..7632edc15b17 100644
--- a/pkgs/servers/xmpp/pyMAILt/default.nix
+++ b/pkgs/servers/xmpp/pyMAILt/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 		sha256 = "15301252e52b4ccb2156baefed8982a2a0cce3ae8eae3caf3cc28dfa615c8d6e";
 	};
 
-  pythonPath = [ xmpppy ];
+  requiredPythonModules = [ xmpppy ];
   buildInputs = [ pythonPackages.wrapPython ];
 
   installPhase = ''
diff --git a/pkgs/tools/audio/dir2opus/default.nix b/pkgs/tools/audio/dir2opus/default.nix
index 872006547031..e488074ab817 100644
--- a/pkgs/tools/audio/dir2opus/default.nix
+++ b/pkgs/tools/audio/dir2opus/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   pname = "dir2opus";
   inherit version;
 
-  pythonPath = [ mutagen ];
+  requiredPythonModules = [ mutagen ];
   buildInputs = [ wrapPython ];
   propagatedBuildInputs = [ opusTools mpg123 ];
 
diff --git a/pkgs/tools/audio/mpdsync/default.nix b/pkgs/tools/audio/mpdsync/default.nix
index 51f5ba656168..02a316ba7e75 100644
--- a/pkgs/tools/audio/mpdsync/default.nix
+++ b/pkgs/tools/audio/mpdsync/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
     sha256 = "1mfg3ipqj5dvyyqbgp6ia6sc1ja5gmm2c9mfrwx0jw2dl182if6q";
   };
 
-  pythonPath = [ mpd2 ];
+  requiredPythonModules = [ mpd2 ];
 
   nativeBuildInputs = [
     wrapPython
diff --git a/pkgs/tools/bluetooth/blueberry/default.nix b/pkgs/tools/bluetooth/blueberry/default.nix
index 16563c380998..6a28ed0961fb 100644
--- a/pkgs/tools/bluetooth/blueberry/default.nix
+++ b/pkgs/tools/bluetooth/blueberry/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     utillinux
   ];
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     dbus-python
     pygobject3
     setproctitle
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-    wrapPythonProgramsIn $out/lib "$out $pythonPath"
+    wrapPythonProgramsIn $out/lib "$out $requiredPythonModules"
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/bluetooth/blueman/default.nix b/pkgs/tools/bluetooth/blueman/default.nix
index ac50f3667c4e..39f3845ef80a 100644
--- a/pkgs/tools/bluetooth/blueman/default.nix
+++ b/pkgs/tools/bluetooth/blueman/default.nix
@@ -24,7 +24,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ bluez gtk3 pythonPackages.python librsvg
                   gnome3.adwaita-icon-theme iproute libappindicator networkmanager ]
-                ++ pythonPath
+                ++ requiredPythonModules
                 ++ lib.optional withPulseAudio libpulseaudio;
 
   patches = [
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
     sed -i 's,CDLL(",CDLL("${libpulseaudio.out}/lib/,g' blueman/main/PulseAudioUtils.py
   '';
 
-  pythonPath = with pythonPackages; [ pygobject3 pycairo ];
+  requiredPythonModules = with pythonPackages; [ pygobject3 pycairo ];
 
   propagatedUserEnvPkgs = [ obex_data_server ];
 
@@ -56,8 +56,8 @@ in stdenv.mkDerivation rec {
   postFixup = ''
     makeWrapperArgs="--prefix PATH ':' ${binPath}"
     # This mimics ../../../development/interpreters/python/wrap.sh
-    wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
-    wrapPythonProgramsIn "$out/libexec" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/bin" "$out $requiredPythonModules"
+    wrapPythonProgramsIn "$out/libexec" "$out $requiredPythonModules"
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/graphics/facedetect/default.nix b/pkgs/tools/graphics/facedetect/default.nix
index 690c7336b695..a5c40d1c5a45 100644
--- a/pkgs/tools/graphics/facedetect/default.nix
+++ b/pkgs/tools/graphics/facedetect/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ python2Packages.python python2Packages.wrapPython ];
-  pythonPath = [ python2Packages.numpy python2Packages.opencv4 ];
+  requiredPythonModules = [ python2Packages.numpy python2Packages.opencv4 ];
 
   phases = [ "unpackPhase" "patchPhase" "installPhase" ];
 
diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
index a3e973be544c..aaa1ab6a47a9 100644
--- a/pkgs/tools/misc/svtplay-dl/default.nix
+++ b/pkgs/tools/misc/svtplay-dl/default.nix
@@ -17,8 +17,8 @@ in stdenv.mkDerivation rec {
     sha256 = "0gcw7hwbr9jniwvqix37vvd2fiplsz70qab9w45d21i8jrfnhxb5";
   };
 
-  pythonPaths = [ pycrypto pyyaml requests ];
-  buildInputs = [ python perl nose mock makeWrapper python-dateutil setuptools ] ++ pythonPaths;
+  requiredPythonModuless = [ pycrypto pyyaml requests ];
+  buildInputs = [ python perl nose mock makeWrapper python-dateutil setuptools ] ++ requiredPythonModuless;
   nativeBuildInputs = [ gitMinimal zip ];
 
   postPatch = ''
diff --git a/pkgs/tools/security/hash-slinger/default.nix b/pkgs/tools/security/hash-slinger/default.nix
index 4fa0499f1dde..404f0d6f6c7b 100644
--- a/pkgs/tools/security/hash-slinger/default.nix
+++ b/pkgs/tools/security/hash-slinger/default.nix
@@ -13,11 +13,11 @@ in stdenv.mkDerivation rec {
     sha256 = "05wn744ydclpnpyah6yfjqlfjlasrrhzj48lqmm5a91nyps5yqyn";
   };
 
-  pythonPath = with pythonPackages; [ dnspython m2crypto ipaddr python-gnupg
+  requiredPythonModules = with pythonPackages; [ dnspython m2crypto ipaddr python-gnupg
                                       pyunbound ];
 
   buildInputs = [ pythonPackages.wrapPython ];
-  propagatedBuildInputs = [ unbound libreswan ] ++ pythonPath;
+  propagatedBuildInputs = [ unbound libreswan ] ++ requiredPythonModules;
   propagatedUserEnvPkgs = [ unbound libreswan ];
 
   patchPhase = ''
diff --git a/pkgs/tools/system/throttled/default.nix b/pkgs/tools/system/throttled/default.nix
index 71bb6dfb357d..77f3164c8dff 100644
--- a/pkgs/tools/system/throttled/default.nix
+++ b/pkgs/tools/system/throttled/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ python3Packages.wrapPython ];
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     configparser
     dbus-python
     pygobject3
diff --git a/pkgs/tools/text/yaml-merge/default.nix b/pkgs/tools/text/yaml-merge/default.nix
index b91d24e1137d..1b7c6ccc2273 100644
--- a/pkgs/tools/text/yaml-merge/default.nix
+++ b/pkgs/tools/text/yaml-merge/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
     sha256 = "0mwda2shk43i6f22l379fcdchmb07fm7nf4i2ii7fk3ihkhb8dgp";
   };
 
-  pythonPath = with pythonPackages; [ pyyaml ];
+  requiredPythonModules = with pythonPackages; [ pyyaml ];
   nativeBuildInputs = [ pythonPackages.wrapPython ];
 
   installPhase = ''
diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
index 78ddc8e6dfd5..112d87dd0da7 100644
--- a/pkgs/tools/virtualization/mininet/default.nix
+++ b/pkgs/tools/virtualization/mininet/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   buildFlags = [ "mnexec" ];
   makeFlags = [ "PREFIX=$(out)" ];
 
-  pythonPath = [ python.pkgs.setuptools ];
+  requiredPythonModules = [ python.pkgs.setuptools ];
   buildInputs = [ python which help2man ];
 
   installTargets = [ "install-mnexec" "install-manpages" ];
