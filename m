From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fixup! mikutter: 4.0.0 -> 4.1.4
Date: Wed, 14 Apr 2021 19:57:21 +0000
Message-ID: <119454.patch.db2b7e515b31@nixpkgs.nixlore.dev>
In-Reply-To: <119454@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454/commits/db2b7e515b31db704aa60c9fea0cae58077bcf9d
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mikutter/default.nix   | 126 +++++++++++++-----
 .../mikutter/test_plugin.rb                   |  10 ++
 .../instant-messengers/mikutter/update.nix    |  56 --------
 .../instant-messengers/mikutter/update.sh     |  46 +++++++
 .../ruby-modules/gem-config/default.nix       |  31 +++--
 5 files changed, 163 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/mikutter/test_plugin.rb
 delete mode 100644 pkgs/applications/networking/instant-messengers/mikutter/update.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/mikutter/update.sh

diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
index 1722fbdb1029..9a56da7b6283 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
@@ -4,26 +4,31 @@
 , bundlerEnv
 , alsaUtils
 , atk
-, bundix
-, bundler
-, common-updater-scripts
-, curl
-, desktop-file-utils
+, copyDesktopItems
 , gobject-introspection
 , gtk2
-, jq
 , ruby
+, libicns
 , libnotify
+, makeDesktopItem
 , which
 , wrapGAppsHook
 , writers
+, writeText
 }:
 
 let
-  version = "4.1.4";
+  # NOTE: $out may have different values depending on context
+  mikutterPaths = rec {
+    optPrefixDir = "$out/opt/mikutter";
+    appPrefixDir = "$out/Applications/mikutter.app/Contents";
+    appBinDir = "${appPrefixDir}/MacOS";
+    appResourceDir = "${appPrefixDir}/Resources";
+    iconPath = "${optPrefixDir}/core/skin/data/icon.png";
+  };
 
   gems = bundlerEnv {
-    name = "mikutter-${version}-gems";
+    name = "mikutter-gems"; # leave the version out to enable package reuse
     gemdir = ./deps;
     groups = [ "default" "plugin" ];
     inherit ruby;
@@ -39,19 +44,44 @@ let
     copyGemFiles = true;
   };
 
+  mkDesktopItem = { description }:
+    makeDesktopItem {
+      name = "mikutter";
+      desktopName = "mikutter";
+      exec = "mikutter";
+      icon = "mikutter";
+      categories = "Network;";
+      comment = description;
+      extraDesktopEntries.Keywords = "Mastodon;";
+    };
+
+  mkInfoPlist = { version }:
+    writeText "Info.plist" (lib.generators.toPlist { } {
+      CFBundleName = "mikutter";
+      CFBundleDisplayName = "mikutter";
+      CFBundleExecutable = "mikutter";
+      CFBundleIconFile = "mikutter";
+      CFBundleIdentifier = "net.hachune.mikutter";
+      CFBundleInfoDictionaryVersion = "6.0";
+      CFBundlePackageType = "APPL";
+      CFBundleVersion = version;
+      CFBundleShortVersionString = version;
+    });
+
   inherit (gems) wrappedRuby;
 in
-stdenv.mkDerivation rec {
+with mikutterPaths; stdenv.mkDerivation rec {
   pname = "mikutter";
-  inherit version;
+  version = "4.1.4";
 
   src = fetchurl {
     url = "https://mikutter.hachune.net/bin/mikutter-${version}.tar.gz";
     sha256 = "05253nz4i1lmnq6czj48qdab2ny4vx2mznj6nsn2l1m2z6zqkwk3";
   };
 
-  nativeBuildInputs = [ desktop-file-utils wrapGAppsHook ];
-  buildInputs = lib.optionals stdenv.isLinux [
+  nativeBuildInputs = [ copyDesktopItems wrapGAppsHook ]
+    ++ lib.optionals stdenv.isDarwin [ libicns ];
+  buildInputs = [
     atk
     gtk2
     gobject-introspection
@@ -60,45 +90,67 @@ stdenv.mkDerivation rec {
     wrappedRuby
   ] ++ lib.optionals stdenv.isLinux [ alsaUtils ];
 
-  postUnpack = "rm -rf vendor";
+  scriptPath = lib.makeBinPath (
+    [ wrappedRuby libnotify which ]
+    ++ lib.optionals stdenv.isLinux [ alsaUtils ]
+  );
+
+  postUnpack = ''
+    rm -rf vendor
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/applications $out/opt/mikutter
+    mkdir -p $out/bin ${optPrefixDir}
 
-    install -v -D -m644 README $out/share/doc/mikutter/README
-    install -v -D -m644 LICENSE $out/share/doc/mikutter/LICENSE
-    desktop-file-install --dir $out/share/applications \
-      --set-key Exec --set-value $out/bin/mikutter \
-      --set-key Icon --set-value $out/opt/mikutter/core/skin/data/icon.png \
-      deployment/appimage/mikutter.desktop
-    rm -rv README LICENSE deployment
+    install -Dm644 README $out/share/doc/mikutter/README
+    install -Dm644 LICENSE $out/share/doc/mikutter/LICENSE
+    rm -r README LICENSE deployment
 
-    cp -rv . $out/opt/mikutter
+    cp -r . ${optPrefixDir}
 
-    # HACK: wrapGAppsHook wants a file not a symlink. postFixup puts it back
-    # where back in place.
-    mv $out/opt/mikutter/mikutter.rb $out/bin/mikutter
-
-    gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ wrappedRuby alsaUtils libnotify]}"
+    gappsWrapperArgsHook # FIXME: currently runs at preFixup
+    wrapGApp ${optPrefixDir}/mikutter.rb \
+      --prefix PATH : "${scriptPath}" \
       --set DISABLE_BUNDLER_SETUP 1
-    )
+    mv ${optPrefixDir}/mikutter.rb $out/bin/mikutter
+
+    install -Dm644 ${iconPath} $out/share/icons/hicolor/256x256/apps/mikutter.png
 
     runHook postInstall
   '';
 
-  postFixup = ''
-    mv $out/bin/.mikutter-wrapped $out/opt/mikutter/mikutter.rb
-    substituteInPlace $out/bin/mikutter \
-      --replace "$out/bin/.mikutter-wrapped" "$out/opt/mikutter/mikutter.rb"
+  postInstall =
+    let
+      infoPlist = mkInfoPlist { inherit version; };
+    in
+    lib.optionalString stdenv.isDarwin ''
+      mkdir -p ${appBinDir} ${appResourceDir}
+      install -Dm644 ${infoPlist} ${appPrefixDir}/Info.plist
+      ln -s $out/bin/mikutter ${appBinDir}/mikutter
+      png2icns ${appResourceDir}/mikutter.icns ${iconPath}
+    '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    testDir="$(mktemp -d)"
+    install -Dm644 ${./test_plugin.rb} "$testDir/plugin/test_plugin/test_plugin.rb"
+
+    $out/bin/mikutter --confroot="$testDir" --plugin=test_plugin --debug
+
+    runHook postInstallCheck
   '';
 
-  passthru.updateScript = import ./update.nix {
-    inherit lib pname version writers bundix bundler common-updater-scripts curl
-      jq;
-  };
+  desktopItems = [
+    (mkDesktopItem { inherit (meta) description; })
+  ];
+
+  doInstallCheck = true;
+  dontWrapGApps = true; # the target is placed outside of bin/
+
+  passthru.updateScript = ./update.sh;
 
   meta = with lib; {
     description = "An extensible Mastodon client";
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/test_plugin.rb b/pkgs/applications/networking/instant-messengers/mikutter/test_plugin.rb
new file mode 100644
index 000000000000..b19c15cd304f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/mikutter/test_plugin.rb
@@ -0,0 +1,10 @@
+# Tests mikutter's event system.
+
+Plugin.create(:test_plugin) do
+  require 'logger'
+  Delayer.new do
+    log = Logger.new(STDOUT)
+    log.info("loaded test_plugin")
+    exit
+  end
+end
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.nix b/pkgs/applications/networking/instant-messengers/mikutter/update.nix
deleted file mode 100644
index 595e670d7c9e..000000000000
--- a/pkgs/applications/networking/instant-messengers/mikutter/update.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, pname
-, version
-, writers
-, bundix
-, bundler
-, common-updater-scripts
-, curl
-, jq
-}:
-
-let
-  binPath = lib.makeBinPath [ bundler bundix curl jq common-updater-scripts ];
-in
-writers.writeBash "update-mikutter" ''
-  set -euxo pipefail
-
-  export PATH="${binPath}''${PATH:+:}$PATH"
-
-  main() {
-    local version="$(queryLatestVersion)"
-    if [[ "$version" == "${version}" ]]; then
-      echo "[INFO] Already using the latest version of ${pname}" >&2
-      exit
-    fi
-
-    update-source-version "$UPDATE_NIX_ATTR_PATH" "$version"
-
-    cd "${toString ./.}"
-
-    # Get the path to the latest source. Note that we can't just pass the value
-    # of mikutter.src directly because it'd be evaluated before we can run
-    # updateScript.
-    SRC="$(nix-build ../../../../.. --no-out-link -A mikutter.src)"
-
-    if [[ -d deps ]]; then
-      rm -rf deps
-    fi
-    mkdir deps
-    cd deps
-
-    tar xvf "$SRC" --strip-components=1
-    find . -not -name Gemfile -exec rm {} \;
-    find . -type d -exec rmdir -p --ignore-fail-on-non-empty {} \; || true
-    bundle lock
-    bundix
-  }
-
-  queryLatestVersion() {
-    curl -sS 'https://mikutter.hachune.net/download.json?count=1' \
-      | jq -r '.[].version_string' \
-      | head -n1
-  }
-
-  main "$@"
-''
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.sh b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
new file mode 100755
index 000000000000..1e23f11491fe
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
@@ -0,0 +1,46 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -I nixpkgs=../../../../.. -p bundler bundix curl jq common-updater-scripts
+# shellcheck shell=bash
+
+set -euxo pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+
+main() {
+    local latestVer
+    local srcDir
+
+    if [[ -z "$UPDATE_NIX_ATTR_PATH" ]]; then
+        echo "[ERROR] Please run the following instead:" >&2
+        echo >&2
+        echo "    % nix-shell maintainers/scripts/update.nix --argstr path mikutter" >&2
+        exit 1
+    fi
+
+    latestVer="$(queryLatestVersion)"
+    update-source-version "$UPDATE_NIX_ATTR_PATH" "$latestVer"
+
+    cd "$SCRIPT_DIR"
+
+    rm -rf deps
+    mkdir deps
+    cd deps
+
+    srcDir="$(nix-build ../../../../.. --no-out-link -A mikutter.src)"
+    tar xvf "$srcDir" --strip-components=1
+    find . -not -name Gemfile -exec rm {} \;
+    find . -type d -exec rmdir -p --ignore-fail-on-non-empty {} \; || true
+
+    bundle lock
+    bundix
+}
+
+queryLatestVersion() {
+    curl -sS 'https://mikutter.hachune.net/download.json?count=1' \
+        | jq -r '.[].version_string' \
+        | head -n1
+}
+
+main "$@"
+
+# vim:set ft=bash:
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 8af8bcaaf5c3..9a8724b7fa84 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -25,8 +25,7 @@
 , cairo, re2, rake, gobject-introspection, gdk-pixbuf, zeromq, czmq, graphicsmagick, libcxx
 , file, libvirt, glib, vips, taglib, libopus, linux-pam, libidn, protobuf, fribidi, harfbuzz
 , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook, atk
-, bundler, libsass, libselinux ? null, libsepol ? null, shared-mime-info, libthai
-, libdatrie
+, bundler, libsass, libselinux, libsepol, shared-mime-info, libthai, libdatrie
 }@args:
 
 let
@@ -42,7 +41,8 @@ in
 {
   atk = attrs: {
     dependencies = attrs.dependencies ++ [ "gobject-introspection" ];
-    nativeBuildInputs = [ rake bundler pkg-config ];
+    nativeBuildInputs = [ rake bundler pkg-config ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     propagatedBuildInputs = [ gobject-introspection wrapGAppsHook atk ];
   };
 
@@ -62,12 +62,14 @@ in
     };
 
   cairo = attrs: {
-    nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [ pkg-config ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     buildInputs = [ gtk2 pcre xorg.libpthreadstubs xorg.libXdmcp];
   };
 
   cairo-gobject = attrs: {
-    nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [ pkg-config ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     buildInputs = [ cairo pcre xorg.libpthreadstubs xorg.libXdmcp ];
   };
 
@@ -190,7 +192,8 @@ in
   };
 
   gdk_pixbuf2 = attrs: {
-    nativeBuildInputs = [ pkg-config bundler rake ];
+    nativeBuildInputs = [ pkg-config bundler rake ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     propagatedBuildInputs = [ gobject-introspection wrapGAppsHook gdk-pixbuf ];
   };
 
@@ -200,7 +203,8 @@ in
   };
 
   gio2 = attrs: {
-    nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [ pkg-config ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     buildInputs = [ gtk2 pcre gobject-introspection ] ++ lib.optionals stdenv.isLinux [ util-linux libselinux libsepol ];
   };
 
@@ -236,7 +240,8 @@ in
   };
 
   glib2 = attrs: {
-    nativeBuildInputs = [ pkg-config ];
+    nativeBuildInputs = [ pkg-config ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     buildInputs = [ gtk2 pcre ];
   };
 
@@ -245,7 +250,7 @@ in
       binutils pkg-config
     ] ++ lib.optionals stdenv.isLinux [
       util-linux libselinux libsepol
-    ];
+    ] ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     propagatedBuildInputs = [
       atk
       gdk-pixbuf
@@ -259,12 +264,12 @@ in
       xorg.libpthreadstubs
       xorg.libXdmcp
     ];
-    # CFLAGS must be set for this gem to detect gdkkeysyms.h correctly
-    # CFLAGS = "-I${gtk2.dev}/include/gtk-2.0 -I/non-existent-path";
+    dontStrip = stdenv.isDarwin;
   };
 
   gobject-introspection = attrs: {
-    nativeBuildInputs = [ pkg-config pcre ];
+    nativeBuildInputs = [ pkg-config pcre ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     propagatedBuildInputs = [ gobject-introspection wrapGAppsHook glib ];
   };
 
@@ -456,7 +461,7 @@ in
       pcre
       xorg.libpthreadstubs
       xorg.libXdmcp
-    ];
+    ] ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
     buildInputs = [ libdatrie libthai ] ++ lib.optionals stdenv.isLinux [
       libselinux
       libsepol
