From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/37] WIP treewide: replace pythonPath with requiredPythonModules (part 2)
Date: Tue, 03 Nov 2020 11:05:31 +0000
Message-ID: <102613.patch.72ad98397aed@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/72ad98397aedacf0031fa32ac003856d054f6789
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the ones explicitly invoking wrapPythonProgramsIn with
pythonPath. Need to test this.
---
 pkgs/applications/editors/gnome-builder/default.nix         | 4 ++--
 pkgs/applications/misc/dupeguru/default.nix                 | 4 ++--
 pkgs/applications/misc/hamster/default.nix                  | 2 +-
 pkgs/applications/misc/kupfer/default.nix                   | 2 +-
 pkgs/applications/misc/yubioath-desktop/default.nix         | 4 ++--
 .../networking/instant-messengers/mirage/default.nix        | 4 ++--
 .../networking/mailreaders/claws-mail/default.nix           | 4 ++--
 .../applications/networking/mailreaders/claws-mail/gtk3.nix | 4 ++--
 .../applications/networking/newsreaders/liferea/default.nix | 4 ++--
 pkgs/applications/science/electronics/kicad/default.nix     | 4 ++--
 pkgs/applications/version-management/rabbitvcs/default.nix  | 4 ++--
 pkgs/development/libraries/geis/default.nix                 | 4 ++--
 pkgs/development/python-modules/deskcon/default.nix         | 4 ++--
 pkgs/development/tools/sourcetrail/python.nix               | 6 +++---
 pkgs/misc/drivers/hplip/3.16.11.nix                         | 4 ++--
 pkgs/misc/drivers/hplip/3.18.5.nix                          | 4 ++--
 pkgs/misc/drivers/hplip/default.nix                         | 4 ++--
 pkgs/os-specific/linux/bcc/default.nix                      | 2 +-
 pkgs/tools/backup/duplicity/default.nix                     | 2 +-
 pkgs/tools/misc/system-config-printer/default.nix           | 4 ++--
 pkgs/tools/misc/yubikey-manager-qt/default.nix              | 4 ++--
 pkgs/tools/security/nmap/default.nix                        | 4 ++--
 22 files changed, 41 insertions(+), 41 deletions(-)

diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
index a2228c4b66bf..30e84948d81c 100644
--- a/pkgs/applications/editors/gnome-builder/default.nix
+++ b/pkgs/applications/editors/gnome-builder/default.nix
@@ -122,10 +122,10 @@ stdenv.mkDerivation rec {
       meson test --print-errorlogs
   '';
 
-  pythonPath = with python3.pkgs; computeRequiredPythonModules [ pygobject3 ];
+  requiredPythonModules = with python3.pkgs; computeRequiredPythonModules [ pygobject3 ];
 
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(
       --prefix PYTHONPATH : "$program_PYTHONPATH"
     )
diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
index 51e1b77096d2..7492defa01d8 100644
--- a/pkgs/applications/misc/dupeguru/default.nix
+++ b/pkgs/applications/misc/dupeguru/default.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
     qt5.wrapQtAppsHook
   ];
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     pyqt5
     send2trash
     sphinx
@@ -58,7 +58,7 @@ python3Packages.buildPythonApplication rec {
   # Executable in $out/bin is a symlink to $out/share/dupeguru/run.py
   # so wrapPythonPrograms hook does not handle it automatically.
   postFixup = ''
-    wrapPythonProgramsIn "$out/share/dupeguru" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/share/dupeguru" "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/misc/hamster/default.nix b/pkgs/applications/misc/hamster/default.nix
index 3b66fe99c496..873040e5917d 100644
--- a/pkgs/applications/misc/hamster/default.nix
+++ b/pkgs/applications/misc/hamster/default.nix
@@ -49,7 +49,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   postFixup = ''
-    wrapPythonProgramsIn $out/libexec "$out $pythonPath"
+    wrapPythonProgramsIn $out/libexec "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
index 20acb5cd9695..6987396fe084 100644
--- a/pkgs/applications/misc/kupfer/default.nix
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -37,7 +37,7 @@ buildPythonApplication rec {
 
   postInstall = ''
     gappsWrapperArgs+=(
-      "--prefix" "PYTHONPATH" : "${makePythonPath propagatedBuildInputs}"
+      "--prefix" "PYTHONPATH" : "${makePythonPath requiredPythonModules}"
       "--set" "PYTHONNOUSERSITE" "1"
     )
   '';
diff --git a/pkgs/applications/misc/yubioath-desktop/default.nix b/pkgs/applications/misc/yubioath-desktop/default.nix
index c6a1022288f7..6c16f119d387 100644
--- a/pkgs/applications/misc/yubioath-desktop/default.nix
+++ b/pkgs/applications/misc/yubioath-desktop/default.nix
@@ -24,13 +24,13 @@ mkDerivation rec {
       --replace '/usr/bin' "$out/bin"
   '';
 
-  pythonPath = [ yubikey-manager ];
+  requiredPythonModules = [ yubikey-manager ];
 
   # Need LD_PRELOAD for libykpers as the Nix cpython disables ctypes.cdll.LoadLibrary
   # support that the yubicommon library uses to load libykpers
 
   postInstall = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     wrapProgram $out/bin/yubioath-desktop \
       --prefix PYTHONPATH : "$program_PYTHONPATH" \
       --prefix QML2_IMPORT_PATH : "${pyotherside}/${qtbase.qtQmlPrefix}" \
diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
index e939b76d29e5..f951212f9a90 100644
--- a/pkgs/applications/networking/instant-messengers/mirage/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mirage/default.nix
@@ -34,13 +34,13 @@ mkDerivation rec {
 
   requiredPythonModules = pypkgs;
 
-  pythonPath = pypkgs;
+  requiredPythonModules = pypkgs;
 
   qmakeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   dontWrapQtApps = true;
   postInstall = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     wrapProgram $out/bin/mirage \
       --prefix PYTHONPATH : "$PYTHONPATH" \
       "''${qtWrapperArgs[@]}"
diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index 4cc1d2ee6424..900f7c072566 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -95,10 +95,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  pythonPath = with python.pkgs; [ pygobject2 pygtk ];
+  requiredPythonModules = with python.pkgs; [ pygobject2 pygtk ];
 
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PYTHONPATH : "$program_PYTHONPATH")
   '';
 
diff --git a/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix b/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix
index 67489ecf76a2..ff9c641eac5f 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix
@@ -97,10 +97,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  pythonPath = with python.pkgs; [ pygobject2 pygtk ];
+  requiredPythonModules = with python.pkgs; [ pygobject2 pygtk ];
 
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PYTHONPATH : "$program_PYTHONPATH")
   '';
 
diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
index 8ec460802375..3ee433fc6fd8 100644
--- a/pkgs/applications/networking/newsreaders/liferea/default.nix
+++ b/pkgs/applications/networking/newsreaders/liferea/default.nix
@@ -59,13 +59,13 @@ stdenv.mkDerivation rec {
     gst-plugins-bad
   ]);
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     pygobject3
     pycairo
   ];
 
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(--prefix PYTHONPATH : "$program_PYTHONPATH")
   '';
 
diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 7290503311d3..de7d85229330 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -178,7 +178,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontFixup = true;
 
-  pythonPath = optionals (withScripting)
+  requiredPythonModules = optionals (withScripting)
     [ wxPython python.pkgs.six ];
 
   nativeBuildInputs = [ makeWrapper ]
@@ -220,7 +220,7 @@ stdenv.mkDerivation rec {
     in
     (concatStringsSep "\n"
       (flatten [
-        (optionalString (withScripting) "buildPythonPath \"${base} $pythonPath\" \n")
+        (optionalString (withScripting) "buildPythonPath \"${base} $requiredPythonModules\" \n")
 
         # wrap each of the directly usable tools
         (map
diff --git a/pkgs/applications/version-management/rabbitvcs/default.nix b/pkgs/applications/version-management/rabbitvcs/default.nix
index 2c58e15c443d..949d860add5c 100644
--- a/pkgs/applications/version-management/rabbitvcs/default.nix
+++ b/pkgs/applications/version-management/rabbitvcs/default.nix
@@ -11,7 +11,7 @@ python2Packages.buildPythonApplication rec {
     sha256 = "01cr16zf3gzsci1hhfli79m34fcx5m1pvswl16rkxxn212yc9fhy";
   };
 
-  pythonPath = with python2Packages; [ configobj dbus-python pygobject2 pygtk simplejson pysvn dulwich tkinter gvfs xdg_utils ];
+  requiredPythonModules = with python2Packages; [ configobj dbus-python pygobject2 pygtk simplejson pysvn dulwich tkinter gvfs xdg_utils ];
 
   prePatch = ''
       sed -ie 's|if sys\.argv\[1\] == "install":|if False:|' ./setup.py
@@ -27,7 +27,7 @@ python2Packages.buildPythonApplication rec {
   postInstall = ''
     mkdir -p $cli/bin
     cp clients/cli/rabbitvcs $cli/bin
-    wrapPythonProgramsIn $cli "$out $pythonPath"
+    wrapPythonProgramsIn $cli "$out $requiredPythonModules"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/geis/default.nix b/pkgs/development/libraries/geis/default.nix
index fd3924fec3ea..4b7d75ccea2c 100644
--- a/pkgs/development/libraries/geis/default.nix
+++ b/pkgs/development/libraries/geis/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  pythonPath = with python3Packages;
+  requiredPythonModules = with python3Packages;
     [ pygobject3  ];
 
   nativeBuildInputs = [ pkgconfig wrapGAppsHook python3Packages.wrapPython];
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(--set PYTHONPATH "$program_PYTHONPATH")
   '';
 
diff --git a/pkgs/development/python-modules/deskcon/default.nix b/pkgs/development/python-modules/deskcon/default.nix
index 7beaa838a825..8ae02a4fcda1 100644
--- a/pkgs/development/python-modules/deskcon/default.nix
+++ b/pkgs/development/python-modules/deskcon/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage {
 
   phases = [ "unpackPhase" "installPhase" ];
 
-  pythonPath = [ pyopenssl pkgs.gtk3 ];
+  requiredPythonModules = [ pyopenssl pkgs.gtk3 ];
 
   installPhase = ''
     substituteInPlace server/deskcon-server --replace "python2" "python"
@@ -30,7 +30,7 @@ buildPythonPackage {
     cp -r "server/"* $out/lib/${python.libPrefix}/site-packages
     mv $out/lib/${python.libPrefix}/site-packages/deskcon-server $out/bin/deskcon-server
 
-    wrapPythonProgramsIn $out/bin "$out $pythonPath"
+    wrapPythonProgramsIn $out/bin "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/tools/sourcetrail/python.nix b/pkgs/development/tools/sourcetrail/python.nix
index 113abb77d61b..9be12e6c7353 100644
--- a/pkgs/development/tools/sourcetrail/python.nix
+++ b/pkgs/development/tools/sourcetrail/python.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ wrapPython cmake swig ];
   buildInputs = [ python ];
-  pythonPath = [ jedi parso ];
+  requiredPythonModules = [ jedi parso ];
 
   dontUseCmakeConfigure = true;
   cmakeFlags = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   '';
 
   checkPhase = ''
-    buildPythonPath "$pythonPath"
+    buildPythonPath "$requiredPythonModules"
 
     # FIXME: some tests are failing
     # PYTHONPATH="$program_PYTHONPATH:SourcetrailDB/build/bindings_python" \
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     cp _sourcetraildb* $out/libexec/_sourcetraildb.so
     popd
 
-    wrapPythonProgramsIn "$out/libexec" "$pythonPath"
+    wrapPythonProgramsIn "$out/libexec" "$requiredPythonModules"
   '';
 
   doCheck = true;
diff --git a/pkgs/misc/drivers/hplip/3.16.11.nix b/pkgs/misc/drivers/hplip/3.16.11.nix
index 452c2c425c1d..e2b40cc73993 100644
--- a/pkgs/misc/drivers/hplip/3.16.11.nix
+++ b/pkgs/misc/drivers/hplip/3.16.11.nix
@@ -63,7 +63,7 @@ python2Packages.buildPythonApplication {
     pkgconfig
   ];
 
-  pythonPath = with python2Packages; [
+  requiredPythonModules = with python2Packages; [
     dbus
     pillow
     pygobject2
@@ -152,7 +152,7 @@ python2Packages.buildPythonApplication {
   # 2. Making our own wrapper pointing directly to the original script.
   dontWrapPythonPrograms = true;
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
 
     for bin in $out/bin/*; do
       py=$(readlink -m $bin)
diff --git a/pkgs/misc/drivers/hplip/3.18.5.nix b/pkgs/misc/drivers/hplip/3.18.5.nix
index f9064720fb64..0ac6473ce0c8 100644
--- a/pkgs/misc/drivers/hplip/3.18.5.nix
+++ b/pkgs/misc/drivers/hplip/3.18.5.nix
@@ -69,7 +69,7 @@ python2Packages.buildPythonApplication {
     pkgconfig
   ];
 
-  pythonPath = with python2Packages; [
+  requiredPythonModules = with python2Packages; [
     dbus
     pillow
     pygobject2
@@ -184,7 +184,7 @@ python2Packages.buildPythonApplication {
   # 2. Making our own wrapper pointing directly to the original script.
   dontWrapPythonPrograms = true;
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
 
     for bin in $out/bin/*; do
       py=$(readlink -m $bin)
diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index afd1f8f6fe4f..da909c621ef9 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -72,7 +72,7 @@ python3Packages.buildPythonApplication {
     removeReferencesTo
   ] ++ stdenv.lib.optional withQt5 qt5.wrapQtAppsHook;
 
-  pythonPath = with python3Packages; [
+  requiredPythonModules = with python3Packages; [
     dbus
     pillow
     pygobject3
@@ -196,7 +196,7 @@ python3Packages.buildPythonApplication {
   # 2. Making our own wrapper pointing directly to the original script.
   dontWrapPythonPrograms = true;
   preFixup = ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
 
     for bin in $out/bin/*; do
       py=$(readlink -m $bin)
diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
index c2547a1cdfef..d5b53575491d 100644
--- a/pkgs/os-specific/linux/bcc/default.nix
+++ b/pkgs/os-specific/linux/bcc/default.nix
@@ -71,7 +71,7 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   postFixup = ''
-    wrapPythonProgramsIn "$out/share/bcc/tools" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/share/bcc/tools" "$out $requiredPythonModules"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index 1152df1a82c9..3c6a8c1b0a21 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -87,7 +87,7 @@ pythonPackages.buildPythonApplication rec {
   '';
 
   preCheck = ''
-    wrapPythonProgramsIn "$PWD/testing/overrides/bin" "$pythonPath"
+    wrapPythonProgramsIn "$PWD/testing/overrides/bin" "$requiredPythonModules"
 
     # Add 'duplicity' to PATH for tests.
     # Normally, 'setup.py test' adds 'build/scripts-2.7/' to PATH before running
diff --git a/pkgs/tools/misc/system-config-printer/default.nix b/pkgs/tools/misc/system-config-printer/default.nix
index 119688adea24..5e73c992a82a 100644
--- a/pkgs/tools/misc/system-config-printer/default.nix
+++ b/pkgs/tools/misc/system-config-printer/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     wrapGAppsHook autoreconfHook
   ];
 
-  pythonPath = with python3Packages; computeRequiredPythonModules [ pycups pycurl dbus-python pygobject3 requests pycairo pysmbc ];
+  requiredPythonModules = with python3Packages; computeRequiredPythonModules [ pycups pycurl dbus-python pygobject3 requests pycairo pysmbc ];
 
   configureFlags = [
     "--with-udev-rules"
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
 
   postInstall =
     ''
-      buildPythonPath "$out $pythonPath"
+      buildPythonPath "$out $requiredPythonModules"
       gappsWrapperArgs+=(
         --prefix PATH : "$program_PATH"
         --set CUPS_DATADIR "${cups-filters}/share/cups"
diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
index 5b5fb66be306..328debe5c9b5 100644
--- a/pkgs/tools/misc/yubikey-manager-qt/default.nix
+++ b/pkgs/tools/misc/yubikey-manager-qt/default.nix
@@ -37,11 +37,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  pythonPath = [ yubikey-manager ];
+  requiredPythonModules = [ yubikey-manager ];
 
   dontWrapQtApps = true;
   postInstall = ''
-    buildPythonPath "$pythonPath"
+    buildPythonPath "$requiredPythonModules"
 
     wrapQtApp $out/bin/ykman-gui \
       --prefix LD_LIBRARY_PATH : "${stdenv.lib.getLib pcsclite}/lib:${yubikey-personalization}/lib" \
diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index f03a794b6800..5b99695c2451 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     "CC=${stdenv.cc.targetPrefix}gcc"
   ];
 
-  pythonPath = with python2.pkgs; optionals graphicalSupport  [
+  requiredPythonModules = with python2.pkgs; optionals graphicalSupport  [
     pygtk pysqlite pygobject2 pycairo
   ];
 
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   ]);
 
   postInstall = optionalString graphicalSupport ''
-    buildPythonPath "$out $pythonPath"
+    buildPythonPath "$out $requiredPythonModules"
     patchPythonScript $out/bin/ndiff
     patchPythonScript $out/bin/zenmap
   '';
