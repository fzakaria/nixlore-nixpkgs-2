From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/61] talon: update, add w2ldecode, add wav2letter_0_2
Date: Mon, 30 Jan 2023 10:01:49 +0000
Message-ID: <213532.patch.c6c0c0762d80@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/c6c0c0762d80c7d85c46a0cd34d211375fdb72bb
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/talon/talon-bin.nix         | 159 +++++++++++-------
 .../accessibility/talon/w2ldecode.nix         |  29 ++++
 .../accessibility/talon/wav2letter_0_2.nix    |  38 +++++
 3 files changed, 162 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/applications/accessibility/talon/w2ldecode.nix
 create mode 100644 pkgs/applications/accessibility/talon/wav2letter_0_2.nix

diff --git a/pkgs/applications/accessibility/talon/talon-bin.nix b/pkgs/applications/accessibility/talon/talon-bin.nix
index b1799743c08e..80887e990150 100644
--- a/pkgs/applications/accessibility/talon/talon-bin.nix
+++ b/pkgs/applications/accessibility/talon/talon-bin.nix
@@ -6,6 +6,7 @@
 , cacert
 , requireFile
 , makeWrapper
+, autoPatchelfHook
 , dbus
 , fontconfig
 , freetype
@@ -35,10 +36,20 @@
 , libinput
 , libxml2
 , speechd
+, qt5
+, python39
+, openssl
+, libusb
+, callPackage
 }:
 
 let
   inherit (lib.importJSON ./src.json) version sha256 url mirrorUrls contentLength lastModified;
+  python3 = python39;
+  w2ldecode = callPackage ./w2ldecode.nix { };
+  # TODO try latest version of wav2letter in https://github.com/flashlight/flashlight/tree/main/flashlight/app/asr
+  # flashlight is not in nixpkgs
+  wav2letter = callPackage ./wav2letter_0_2.nix { };
 in
 
 stdenv.mkDerivation rec {
@@ -48,6 +59,7 @@ stdenv.mkDerivation rec {
   # the original url is mutable.
   # when the original url changed, fallback to mirror urls.
   #src = fetchurl { inherit url sha256; }; # this would fail with the original url
+  # TODO move fetcher to separate file
   src = stdenv.mkDerivation {
     name = builtins.baseNameOf url;
     outputHashMode = "flat";
@@ -109,6 +121,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -149,80 +163,97 @@ stdenv.mkDerivation rec {
     libinput
     libxml2
     speechd
+    qt5.qtbase
+    qt5.qtspeech
+    qt5.qtx11extras
+    openssl
+    libusb
+    qt5.qtsvg
+    qt5.qtgamepad
+    python3
+    wav2letter
+    w2ldecode
   ];
 
   dontBuild = true;
   dontConfigure = true;
 
-  installPhase =
-    let
-      libPath = lib.makeLibraryPath buildInputs;
-    in
-    ''
-      runHook preInstall
-
-      # Copy Talon to the Nix store
-      mkdir -p "$out"
-      mkdir "$out/bin"
-      mkdir -p "$out/etc/udev/rules.d"
-
-      mkdir -p $out/share/applications
-
-      cat << EOF > $out/share/applications/talon.desktop
-        [Desktop Entry]
-        Categories=Utility;
-        Exec=talon
-        Name=Talon
-        Terminal=false
-        Type=Application
-      EOF
-
-      cp 10-talon.rules $out/etc/udev/rules.d
-      # Remove udev compatibility hack using plugdev for older debian/ubuntu
-      # This breaks NixOS usage of these rules (see https://github.com/NixOS/nixpkgs/issues/76482)
-      substituteInPlace $out/etc/udev/rules.d/10-talon.rules --replace 'GROUP="plugdev",' ""
-
-      cp -r lib $out/lib
-      cp talon $out/bin
-      cp -r resources $out/bin/resources
-
-      # Tell talon where to find glibc
-      patchelf \
-        --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        $out/bin/talon
-
-      # Replicate 'run.sh' and add library path
-      wrapProgram "$out/bin/talon" \
-        --unset QT_AUTO_SCREEN_SCALE_FACTOR \
-        --unset QT_SCALE_FACTOR \
-        --set   LC_NUMERIC C \
-        --set   QT_PLUGIN_PATH "$out/lib/plugins" \
-        --set   LD_LIBRARY_PATH "$out/bin/resources/python/lib/python3.9/site-packages/numpy.libs:$out/lib:$out/bin/resources/python/lib:$out/bin/resources/pypy/lib:${libPath}" \
-        --set   QT_DEBUG_PLUGINS 1
-
-      # This will fix the talon repl
-      patchelf \
-        --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        $out/bin/resources/python/bin/python3
-      wrapProgram "$out/bin/resources/python/bin/python3" \
-        --set LD_LIBRARY_PATH ${libPath}
-
-      # The libbz2 derivation in Nix doesn't provide the right .so filename, so
-      # we fake it by adding a link in the lib/ directory
-      (
-        cd "$out/lib"
-        ln -s ${bzip2.out}/lib/libbz2.so.1 libbz2.so.1.0
-        ln -s ${gdbm}/lib/libgdbm.so libgdbm.so.5
-      )
-
-      runHook postInstall
-    '';
+  # TODO use python3 from nixpkgs
+  # talon requires libpython3.9.so.1.0 but nixpkgs has python 3.10
+  installPhase =  let libPath = lib.makeLibraryPath buildInputs; in ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/lib
+    mkdir -p $out/etc/udev/rules.d
+    mkdir -p $out/share/applications
+    mkdir -p $out/opt/talon
+
+    cp talon $out/bin
+
+    # TODO build from https://github.com/mono/SkiaSharp
+    cp lib/libSkiaSharp.so $out/lib
+
+    # TODO copy some? dont copy all python
+    rm -rf resources/python
+    cp -r resources $out/opt/talon/resources
+
+    # based on run.sh
+    wrapProgram $out/bin/talon \
+      --unset QT_AUTO_SCREEN_SCALE_FACTOR \
+      --unset QT_SCALE_FACTOR \
+      --set LC_NUMERIC C \
+      --set QT_PLUGIN_PATH "$out/lib/plugins" \
+      --set LD_LIBRARY_PATH "$out/opt/talon/resources/python/lib/python3.9/site-packages/numpy.libs:$out/lib:$out/opt/talon/resources/python/lib:$out/opt/talon/resources/pypy/lib:${libPath}" \
+      --set QT_DEBUG_PLUGINS 1
+
+    if false; then
+    # fix the talon repl
+    patchelf \
+      --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $out/opt/talon/resources/python/bin/python3
+    # TODO remove?
+    wrapProgram "$out/opt/talon/resources/python/bin/python3" \
+      --set LD_LIBRARY_PATH ${libPath}
+    fi
+    #rm -rf $out/opt/talon/resources/python
+    ln -v -s ${python3} $out/opt/talon/resources/python
+
+    # TODO remove?
+    if false; then
+    (
+      cd $out/lib
+      ln -s ${bzip2.out}/lib/libbz2.so.1 libbz2.so.1.0
+      ln -s ${gdbm}/lib/libgdbm.so libgdbm.so.5
+    )
+    fi
+
+    cat >$out/share/applications/talon.desktop <<EOF
+    [Desktop Entry]
+    Categories=Utility;
+    Exec=talon
+    Name=Talon
+    Terminal=false
+    Type=Application
+    EOF
+
+    cp 10-talon.rules $out/etc/udev/rules.d
+    # Remove udev compatibility hack using plugdev for older debian/ubuntu
+    # This breaks NixOS usage of these rules (see https://github.com/NixOS/nixpkgs/issues/76482)
+    substituteInPlace $out/etc/udev/rules.d/10-talon.rules --replace 'GROUP="plugdev",' ""
+
+    runHook postInstall
+  '';
 
   meta = {
     homepage = "https://talonvoice.com/";
     description = "Voice coding application";
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ milahu ];
     platforms = lib.platforms.linux;
   };
+
+  passthru = {
+    inherit w2ldecode wav2letter;
+  };
 }
diff --git a/pkgs/applications/accessibility/talon/w2ldecode.nix b/pkgs/applications/accessibility/talon/w2ldecode.nix
new file mode 100644
index 000000000000..fbf646a9a01b
--- /dev/null
+++ b/pkgs/applications/accessibility/talon/w2ldecode.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "w2ldecode";
+  version = "unstable-2022-11-29";
+
+  src = fetchFromGitHub {
+    owner = "talonvoice";
+    repo = "w2ldecode";
+    rev = "194a0a97fdf8866d311bc43acc06c374a7050d9a";
+    sha256 = "sha256-ecrW7zZOVbgjZ5xNl3ICiZDxMb6aAbJm59VTOKVmdV8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "https://github.com/talonvoice/w2ldecode";
+    description = "wav2letter decoder";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
new file mode 100644
index 000000000000..b9c6d71c7ee4
--- /dev/null
+++ b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, arrayfire
+, glog
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wav2letter";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "flashlight";
+    repo = "wav2letter";
+    # this breaks because of a bug in fetchurl https://github.com/NixOS/nixpkgs/issues/213560
+    #rev = "v${version}";
+    rev = "b1d1f89f586120a978a4666cffd45c55f0a2e564";
+    sha256 = "sha256-0WH6um0w4uz3lMyvMuS1v2g7hUGcsXq2fbfB6oDlFbQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    arrayfire
+    glog
+  ];
+
+  meta = {
+    homepage = "https://github.com/flashlight/wav2letter";
+    description = "Facebook AI Research's Automatic Speech Recognition Toolkit";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
