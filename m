From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/61] talon-bin: init at 0.3.1
Date: Mon, 30 Jan 2023 10:01:45 +0000
Message-ID: <213532.patch.d39d948ed5cc@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/d39d948ed5ccef534ee9bb8a92ed57649ffb1bb6
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/accessibility/talon/src.json |  10 +
 .../accessibility/talon/talon-bin.nix         | 228 ++++++++++++++++++
 .../accessibility/talon/update.sh             |  93 +++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 333 insertions(+)
 create mode 100644 pkgs/applications/accessibility/talon/src.json
 create mode 100644 pkgs/applications/accessibility/talon/talon-bin.nix
 create mode 100755 pkgs/applications/accessibility/talon/update.sh

diff --git a/pkgs/applications/accessibility/talon/src.json b/pkgs/applications/accessibility/talon/src.json
new file mode 100644
index 000000000000..d6550c4c56e7
--- /dev/null
+++ b/pkgs/applications/accessibility/talon/src.json
@@ -0,0 +1,10 @@
+{
+  "contentLength": 43716124,
+  "lastModified": "Fri, 29 Jul 2022 21:48:55 GMT",
+  "mirrorUrls": [
+    "https://web.archive.org/web/20230103103331/https://talonvoice.com/dl/latest/talon-linux.tar.xz"
+  ],
+  "sha256": "ed12e865ea09421ebd758b49ebc1365e6739561bb2ab3957b03bfde7081cfb34",
+  "url": "https://talonvoice.com/dl/latest/talon-linux.tar.xz",
+  "version": "0.3.1"
+}
diff --git a/pkgs/applications/accessibility/talon/talon-bin.nix b/pkgs/applications/accessibility/talon/talon-bin.nix
new file mode 100644
index 000000000000..b1799743c08e
--- /dev/null
+++ b/pkgs/applications/accessibility/talon/talon-bin.nix
@@ -0,0 +1,228 @@
+# based on https://github.com/nix-community/talon-nix
+
+{ stdenv
+, lib
+, curl
+, cacert
+, requireFile
+, makeWrapper
+, dbus
+, fontconfig
+, freetype
+, glib
+, libGL
+, libxkbcommon_7
+, sqlite
+, udev
+, xorg
+, zlib
+, fetchurl
+, libpulseaudio
+, bzip2
+, ncurses5
+, gdk-pixbuf
+, libuuid
+, libdrm
+, gtk3-x11
+, cairo
+, gdbm
+, gnome2
+, atk
+, wayland
+, wayland-protocols
+, wlroots
+, xwayland
+, libinput
+, libxml2
+, speechd
+}:
+
+let
+  inherit (lib.importJSON ./src.json) version sha256 url mirrorUrls contentLength lastModified;
+in
+
+stdenv.mkDerivation rec {
+  pname = "talon-bin";
+  inherit version;
+
+  # the original url is mutable.
+  # when the original url changed, fallback to mirror urls.
+  #src = fetchurl { inherit url sha256; }; # this would fail with the original url
+  src = stdenv.mkDerivation {
+    name = builtins.baseNameOf url;
+    outputHashMode = "flat";
+    outputHashAlgo = "sha256";
+    outputHash = sha256;
+    inherit url mirrorUrls contentLength lastModified;
+    phases = "buildPhase";
+    nativeBuildInputs = [
+      curl
+      cacert
+    ];
+    # test: force download from mirror
+    #contentLength=$((contentLength - 1))
+    #lastModified="''${lastModified}-old"
+    buildPhase = ''
+      echo "fetching headers from original url $url ..."
+      headers=$(curl -L -I $url)
+      echo "headers:"
+      echo "$headers"
+      # note: -1 to remove trailing \r
+      contentLengthActual=$(echo "$headers" | grep "^Content-Length:" | tail -n1)
+      contentLengthActual=''${contentLengthActual:16: -1}
+      lastModifiedActual=$(echo "$headers" | grep "^Last-Modified:" | tail -n1)
+      lastModifiedActual=''${lastModifiedActual:15: -1}
+
+      if [[ "$contentLengthActual" == "$contentLength" && "$lastModifiedActual" == "$lastModified" ]]
+      then
+        echo "fetching file from original url $url ..."
+        curl -L -o $out $url
+      else
+        echo "note: original url has changed:"
+        if [[ "$contentLengthActual" != "$contentLength" ]]; then
+          echo "-Content-Length: $contentLength"
+          echo "+Content-Length: $contentLengthActual"
+        fi
+        if [[ "$lastModifiedActual" != "$lastModified" ]]; then
+          echo "-Last-Modified: $lastModified"
+          echo "+Last-Modified: $lastModifiedActual"
+        fi
+        for url in "''${mirrorUrls[@]}"; do
+          echo "fetching file from mirror $url ..."
+          curl -L -o temp $url # TODO keep time?
+          stat temp # debug
+          contentLengthActual=$(stat -c%s temp)
+          if [[ "$contentLengthActual" == "$contentLength" ]]; then
+            mv temp $out
+            break
+          else
+            echo "note: mirror url has changed:"
+            echo "-Content-Length: $contentLength"
+            echo "+Content-Length: $contentLengthActual"
+          fi
+        done
+      fi
+    '';
+  };
+
+  preferLocalBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    stdenv.cc.libc
+    dbus
+    fontconfig
+    freetype
+    glib
+    libGL
+    libxkbcommon_7
+    sqlite
+    zlib
+    libpulseaudio
+    udev
+    xorg.libX11
+    xorg.libSM
+    xorg.libXcursor
+    xorg.libICE
+    xorg.libXrender
+    xorg.libxcb
+    xorg.libXext
+    xorg.libXcomposite
+    bzip2
+    ncurses5
+    libuuid
+    gtk3-x11
+    gdk-pixbuf
+    cairo
+    libdrm
+    gnome2.pango
+    gdbm
+    atk
+    wayland
+    wayland-protocols
+    wlroots
+    xwayland
+    libinput
+    libxml2
+    speechd
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase =
+    let
+      libPath = lib.makeLibraryPath buildInputs;
+    in
+    ''
+      runHook preInstall
+
+      # Copy Talon to the Nix store
+      mkdir -p "$out"
+      mkdir "$out/bin"
+      mkdir -p "$out/etc/udev/rules.d"
+
+      mkdir -p $out/share/applications
+
+      cat << EOF > $out/share/applications/talon.desktop
+        [Desktop Entry]
+        Categories=Utility;
+        Exec=talon
+        Name=Talon
+        Terminal=false
+        Type=Application
+      EOF
+
+      cp 10-talon.rules $out/etc/udev/rules.d
+      # Remove udev compatibility hack using plugdev for older debian/ubuntu
+      # This breaks NixOS usage of these rules (see https://github.com/NixOS/nixpkgs/issues/76482)
+      substituteInPlace $out/etc/udev/rules.d/10-talon.rules --replace 'GROUP="plugdev",' ""
+
+      cp -r lib $out/lib
+      cp talon $out/bin
+      cp -r resources $out/bin/resources
+
+      # Tell talon where to find glibc
+      patchelf \
+        --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        $out/bin/talon
+
+      # Replicate 'run.sh' and add library path
+      wrapProgram "$out/bin/talon" \
+        --unset QT_AUTO_SCREEN_SCALE_FACTOR \
+        --unset QT_SCALE_FACTOR \
+        --set   LC_NUMERIC C \
+        --set   QT_PLUGIN_PATH "$out/lib/plugins" \
+        --set   LD_LIBRARY_PATH "$out/bin/resources/python/lib/python3.9/site-packages/numpy.libs:$out/lib:$out/bin/resources/python/lib:$out/bin/resources/pypy/lib:${libPath}" \
+        --set   QT_DEBUG_PLUGINS 1
+
+      # This will fix the talon repl
+      patchelf \
+        --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        $out/bin/resources/python/bin/python3
+      wrapProgram "$out/bin/resources/python/bin/python3" \
+        --set LD_LIBRARY_PATH ${libPath}
+
+      # The libbz2 derivation in Nix doesn't provide the right .so filename, so
+      # we fake it by adding a link in the lib/ directory
+      (
+        cd "$out/lib"
+        ln -s ${bzip2.out}/lib/libbz2.so.1 libbz2.so.1.0
+        ln -s ${gdbm}/lib/libgdbm.so libgdbm.so.5
+      )
+
+      runHook postInstall
+    '';
+
+  meta = {
+    homepage = "https://talonvoice.com/";
+    description = "Voice coding application";
+    license = lib.licenses.unfree;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/accessibility/talon/update.sh b/pkgs/applications/accessibility/talon/update.sh
new file mode 100755
index 000000000000..53e31a86ce12
--- /dev/null
+++ b/pkgs/applications/accessibility/talon/update.sh
@@ -0,0 +1,93 @@
+#! /usr/bin/env bash
+
+# https://talonvoice.com/
+# https://github.com/talonvoice/talon
+
+urlbase='https://talonvoice.com/dl/latest/'
+
+file_changelog='changelog.html'
+file_archive='talon-linux.tar.xz'
+
+source_json_file='src.json'
+
+set -e
+
+# check dependencies
+for cmd in curl jq sha256sum; do
+  if ! command -v $cmd >/dev/null; then
+    echo "error: please install $cmd"
+    exit 1
+  fi
+done
+
+cd "$(dirname "$0")"
+
+# parse old source info
+old_source_json="$(< $source_json_file)"
+contentLength="$(echo "$old_source_json" | jq -r .contentLength)"
+lastModified="$(echo "$old_source_json" | jq -r .lastModified)"
+
+# fetch actual source info
+url="$urlbase$file_archive"
+echo "fetching headers from $url ..."
+headers=$(curl -L -I $url)
+echo "headers:"
+echo "$headers"
+# note: -1 to remove trailing \r
+contentLengthActual=$(echo "$headers" | grep "^Content-Length:" | tail -n1)
+contentLengthActual=''${contentLengthActual:16: -1}
+lastModifiedActual=$(echo "$headers" | grep "^Last-Modified:" | tail -n1)
+lastModifiedActual=''${lastModifiedActual:15: -1}
+
+if [[ "$contentLengthActual" == "$contentLength" && "$lastModifiedActual" == "$lastModified" ]]
+then
+    echo "done: source is up-to-date"
+    exit
+fi
+
+echo "note: original url has changed:"
+if [[ "$contentLengthActual" != "$contentLength" ]]; then
+    echo "-Content-Length: $contentLength"
+    echo "+Content-Length: $contentLengthActual"
+fi
+if [[ "$lastModifiedActual" != "$lastModified" ]]; then
+    echo "-Last-Modified: $lastModified"
+    echo "+Last-Modified: $lastModifiedActual"
+fi
+
+tempfile=$(mktemp --suffix=-$file_archive)
+echo "fetching file from $url to $tempfile ..."
+# TODO restore
+#curl -L $url -o $tempfile
+echo foo >$tempfile # test
+sha256Actual=$(sha256sum $tempfile)
+sha256Actual=${sha256Actual:0:64}
+rm $tempfile
+
+url="$urlbase$file_changelog"
+echo "fetching version from $url ..."
+tempfile=$(mktemp --suffix=-$file_changelog)
+curl -L $url -o $tempfile
+# example: <h2>0.3.1 (Jul 28, 2022)</h2>
+versionActual=$(head -n1 $tempfile | sed -E 's|^<h2>([0-9.]+).*?</h2>$|\1|')
+rm $tempfile
+
+# update source info
+new_source_json="$(
+    echo "$old_source_json" | jq --sort-keys --slurp '
+        [.[0], {
+            "contentLength": $contentLength,
+            "lastModified": $lastModified,
+            "mirrorUrls": []
+        }] | add
+    ' \
+    --argjson contentLength "$contentLengthActual" \
+    --arg lastModified "$lastModifiedActual"
+)"
+
+echo "new_source_json:"
+echo "$new_source_json"
+
+echo "$new_source_json" >$source_json_file
+
+echo "todo: add mirror urls to $source_json_file"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 033c5dc4c81d..3651bf33e4a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12211,6 +12211,8 @@ with pkgs;
   inherit (callPackages ../applications/networking/taler { })
     taler-exchange taler-merchant;
 
+  talon-bin = callPackage ../applications/accessibility/talon/talon-bin.nix { };
+
   tandoor-recipes = callPackage ../applications/misc/tandoor-recipes { };
 
   tangram = callPackage ../applications/networking/instant-messengers/tangram { };
