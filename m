From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: fix wrapProgram paths and remove argv0 workarounds
Date: Tue, 20 Sep 2022 14:35:54 +0000
Message-ID: <192086.patch.bb55ae0036f5@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086/commits/bb55ae0036f54ea74967e1dc3efc4b59de2dd1c9
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ethminer.nix      |   4 +-
 nixos/modules/system/boot/grow-partition.nix  |   2 +-
 pkgs/applications/audio/carla/default.nix     |   8 --
 .../audio/hqplayer-desktop/default.nix        |  17 +--
 pkgs/applications/emulators/wine/base.nix     |  13 +-
 .../applications/graphics/meshlab/default.nix |   3 +-
 pkgs/applications/misc/albert/default.nix     |   4 +-
 pkgs/applications/misc/blender/default.nix    |  15 +--
 pkgs/applications/misc/clipmenu/default.nix   |   2 -
 .../browsers/firefox-bin/default.nix          |   2 -
 .../mailreaders/thunderbird-bin/default.nix   |   2 -
 pkgs/applications/office/foliate/default.nix  |   5 +-
 pkgs/applications/office/kmymoney/default.nix |   2 +-
 pkgs/applications/office/zim/default.nix      |   1 -
 pkgs/applications/radio/cqrlog/default.nix    |   2 +-
 pkgs/applications/radio/guglielmo/default.nix |   3 +-
 .../science/astronomy/phd2/default.nix        |   5 -
 .../version-management/mercurial/default.nix  |   1 -
 .../window-managers/awesome/default.nix       |   7 +-
 pkgs/common-updater/scripts/mark-broken       |   6 +-
 .../scripts/update-source-version             |  14 +--
 ...-executable-name-for-.desktop-search.patch | 114 ------------------
 ...lugins-qpa-allow-using-nixos-wrapper.patch |  26 ----
 pkgs/desktops/plasma-5/kwin/default.nix       |   2 -
 .../compilers/factor-lang/factor98.nix        |  11 +-
 pkgs/development/compilers/rust/cargo.nix     |   2 +-
 pkgs/development/interpreters/lua-5/wrap.sh   |   4 +-
 .../interpreters/python/wrap-python.nix       |   8 +-
 pkgs/development/interpreters/python/wrap.sh  |   4 +-
 .../development/interpreters/self/default.nix |  16 +--
 pkgs/development/interpreters/self/self       |  16 +--
 .../qt-5/modules/qtwayland-app_id.patch       |  36 ------
 .../libraries/qt-5/modules/qtwayland.nix      |   6 -
 .../vapoursynth/plugin-interface.nix          |   8 +-
 .../databricks-connect/default.nix            |   5 -
 .../python-modules/mat2/default.nix           |   2 -
 .../python-modules/mat2/executable-name.patch |  13 --
 .../tools/build-managers/bloop/default.nix    |  11 +-
 .../tools/build-managers/meson/default.nix    |   2 +-
 .../tools/build-managers/mill/default.nix     |   5 +-
 .../tools/misc/arcanist/default.nix           |   5 +-
 pkgs/development/tools/misc/ccls/default.nix  |   8 +-
 pkgs/development/tools/misc/ccls/wrapper      |   2 +-
 .../tools/misc/help2man/default.nix           |   9 +-
 pkgs/development/tools/ocaml/opam/1.2.2.nix   |   8 +-
 pkgs/development/tools/ocaml/opam/default.nix |   7 +-
 pkgs/development/tools/ocaml/opam/opam.nix.pl |   7 +-
 pkgs/games/unnethack/default.nix              |  12 +-
 pkgs/misc/cups/drivers/canon/default.nix      |   4 +-
 pkgs/misc/lilypond/default.nix                |   5 +-
 pkgs/os-specific/linux/tomb/default.nix       |  10 +-
 pkgs/tools/filesystems/ceph/default.nix       |  17 +--
 pkgs/tools/graphics/piglit/default.nix        |  11 +-
 pkgs/tools/misc/cht.sh/default.nix            |   3 -
 pkgs/tools/misc/execline/default.nix          |  19 +--
 pkgs/tools/misc/unicode/default.nix           |   2 +-
 .../tools/networking/linux-router/default.nix |   5 +-
 .../nikto/NIKTODIR-nix-wrapper-fix.patch      |   2 +-
 pkgs/tools/networking/nikto/default.nix       |   4 +-
 pkgs/tools/networking/slack-cli/default.nix   |   6 +-
 pkgs/tools/security/passage/default.nix       |   6 +-
 61 files changed, 141 insertions(+), 420 deletions(-)
 delete mode 100644 pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
 delete mode 100644 pkgs/desktops/plasma-5/kwin/0003-plugins-qpa-allow-using-nixos-wrapper.patch
 delete mode 100644 pkgs/development/libraries/qt-5/modules/qtwayland-app_id.patch
 delete mode 100644 pkgs/development/python-modules/mat2/executable-name.patch

diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
index 909c49866e54..7d2008d4eab9 100644
--- a/nixos/modules/services/misc/ethminer.nix
+++ b/nixos/modules/services/misc/ethminer.nix
@@ -92,7 +92,7 @@ in
 
       serviceConfig = {
         DynamicUser = true;
-        ExecStartPre = "${pkgs.ethminer}/bin/.ethminer-wrapped --list-devices";
+        ExecStartPre = "${lib.getUnwrapped "${pkgs.ethminer}/bin/ethminer"} --list-devices";
         ExecStartPost = optional (cfg.toolkit == "cuda") "+${getBin config.boot.kernelPackages.nvidia_x11}/bin/nvidia-smi -pl ${toString cfg.maxPower}";
         Restart = "always";
       };
@@ -102,7 +102,7 @@ in
       };
 
       script = ''
-        ${pkgs.ethminer}/bin/.ethminer-wrapped \
+        ${lib.getUnwrapped "${pkgs.ethminer}/bin/ethminer"} \
           --farm-recheck ${toString cfg.recheckInterval} \
           --report-hashrate \
           --${cfg.toolkit} \
diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
index 034b2b9906f5..9912227c7c39 100644
--- a/nixos/modules/system/boot/grow-partition.nix
+++ b/nixos/modules/system/boot/grow-partition.nix
@@ -23,7 +23,7 @@ with lib;
       copy_bin_and_libs ${pkgs.util-linux}/sbin/sfdisk
       copy_bin_and_libs ${pkgs.util-linux}/sbin/lsblk
 
-      substitute "${pkgs.cloud-utils.guest}/bin/.growpart-wrapped" "$out/bin/growpart" \
+      substitute "${lib.getUnwrapped "${pkgs.cloud-utils.guest}/bin/growpart"}" "$out/bin/growpart" \
         --replace "${pkgs.bash}/bin/sh" "/bin/sh" \
         --replace "awk" "gawk" \
         --replace "sed" "gnused"
diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 291c3875cea8..0efd0f54d6c5 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -44,14 +44,6 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  postPatch = ''
-    # --with-appname="$0" is evaluated with $0=.carla-wrapped instead of carla. Fix that.
-    for file in $(grep -rl -- '--with-appname="$0"'); do
-        filename="$(basename -- "$file")"
-        substituteInPlace "$file" --replace '--with-appname="$0"' "--with-appname=\"$filename\""
-    done
-  '';
-
   dontWrapQtApps = true;
   postFixup = ''
     # Also sets program_PYTHONPATH and program_PATH variables
diff --git a/pkgs/applications/audio/hqplayer-desktop/default.nix b/pkgs/applications/audio/hqplayer-desktop/default.nix
index 17c8f936efd1..b7ce756fb3f1 100644
--- a/pkgs/applications/audio/hqplayer-desktop/default.nix
+++ b/pkgs/applications/audio/hqplayer-desktop/default.nix
@@ -60,26 +60,27 @@ mkDerivation rec {
     cp ./usr/share/applications/* $out/share/applications
 
     # documentation
-    mkdir -p $out/share/doc/${pname}
-    cp ./usr/share/doc/hqplayer4desktop/* $out/share/doc/${pname}
+    mkdir -p "$out/share/doc/${pname}"
+    cp ./usr/share/doc/hqplayer4desktop/* "$out/share/doc/${pname}"
 
     # pixmaps
-    mkdir -p $out/share/pixmaps
-    cp ./usr/share/pixmaps/* $out/share/pixmaps
+    mkdir -p "$out/share/pixmaps"
+    cp ./usr/share/pixmaps/* "$out/share/pixmaps"
 
     runHook postInstall
   '';
 
   postInstall = ''
-    for desktopFile in $out/share/applications/*; do
+    for desktopFile in "$out/share/applications"/*; do
       substituteInPlace "$desktopFile" \
-        --replace /usr/bin/ $out/bin/ \
-        --replace /usr/share/doc/ $out/share/doc/
+        --replace /usr/bin/ "$out/bin/" \
+        --replace /usr/share/doc/ "$out/share/doc/"
     done
   '';
 
   postFixup = ''
-    patchelf --replace-needed libomp.so.5 libomp.so $out/bin/.hqplayer4desktop-wrapped
+    patchelf --replace-needed libomp.so.5 libomp.so \
+      "${lib.getUnwrapped "$out/bin/hqplayer4desktop"}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index a280b9d3e3d6..af5e4cf22f66 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -156,20 +156,13 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
     # https://github.com/NixOS/nixpkgs/issues/28486
     # The main problem is that wine-preloader opens and loads the wine(64) binary, and
     # breakage occurs if it finds a shell script instead of the real binary. We solve this
-    # by setting WINELOADER to point to the original binary. Additionally, the locations
-    # of the 32-bit and 64-bit binaries must differ only by the presence of "64" at the
-    # end, due to the logic Wine uses to find the other binary (see get_alternate_loader
-    # in dlls/kernel32/process.c). Therefore we do not use wrapProgram which would move
-    # the binaries to ".wine-wrapped" and ".wine64-wrapped", but use makeWrapper directly,
-    # and move the binaries to ".wine" and ".wine64".
+    # by setting WINELOADER to point to the original binary.
     for i in wine wine64 ; do
       prog="$out/bin/$i"
       if [ -e "$prog" ]; then
-        hidden="$(dirname "$prog")/.$(basename "$prog")"
-        mv "$prog" "$hidden"
-        makeWrapper "$hidden" "$prog" \
+        wrapProgram "$prog" \
           --argv0 "" \
-          --set WINELOADER "$hidden" \
+          --set WINELOADER "${lib.getUnwrapped "$out/bin/$i"}" \
           --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
       fi
     done
diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
index dccfad949633..207a8442b5b7 100644
--- a/pkgs/applications/graphics/meshlab/default.nix
+++ b/pkgs/applications/graphics/meshlab/default.nix
@@ -76,7 +76,8 @@ mkDerivation rec {
   ];
 
   postFixup = ''
-    patchelf --add-needed $out/lib/meshlab/libmeshlab-common.so $out/bin/.meshlab-wrapped
+    patchelf --add-needed "$out/lib/meshlab/libmeshlab-common.so" \
+      "${lib.getUnwrapped "$out/bin/meshlab"}"
   '';
 
   meta = {
diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
index 1239d22f1f3e..076f08a29599 100644
--- a/pkgs/applications/misc/albert/default.nix
+++ b/pkgs/applications/misc/albert/default.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    for i in $out/{bin/.albert-wrapped,lib/albert/plugins/*.so}; do
-      patchelf $i --add-rpath $out/lib/albert
+    for i in "$out/"{${lib.getUnwrapped "bin/albert"},lib/albert/plugins/*.so}; do
+      patchelf "$i" --add-rpath "$out/lib/albert"
     done
   '';
 
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index c6f16733cc21..46fcd7ffd47d 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -142,23 +142,20 @@ stdenv.mkDerivation rec {
   blenderExecutable =
     placeholder "out" + (if stdenv.isDarwin then "/Applications/Blender.app/Contents/MacOS/Blender" else "/bin/blender");
   postInstall = lib.optionalString stdenv.isDarwin ''
-    mkdir $out/Applications
-    mv $out/Blender.app $out/Applications
+    mkdir "$out/Applications"
+    mv "$out/Blender.app" "$out/Applications"
   '' + ''
     buildPythonPath "$pythonPath"
-    wrapProgram $blenderExecutable \
+    wrapProgram "$blenderExecutable" \
       --prefix PATH : $program_PATH \
       --prefix PYTHONPATH : "$program_PYTHONPATH" \
       --add-flags '--python-use-system-env'
   '';
 
-  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
-  # found. See the explanation in libglvnd.
+  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib
+  # can be found. See the explanation in libglvnd.
   postFixup = optionalString cudaSupport ''
-    for program in $out/bin/blender $out/bin/.blender-wrapped; do
-      isELF "$program" || continue
-      addOpenGLRunpath "$program"
-    done
+    addOpenGLRunpath "${lib.getUnwrapped blenderExecutable}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
index c47dd972ccfd..eb4eb23291a3 100644
--- a/pkgs/applications/misc/clipmenu/default.nix
+++ b/pkgs/applications/misc/clipmenu/default.nix
@@ -30,8 +30,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper xsel clipnotify ];
 
   postFixup = ''
-    sed -i "$out/bin/clipctl" -e 's,clipmenud\$,\.clipmenud-wrapped\$,'
-
     wrapProgram "$out/bin/clipmenu" \
       --prefix PATH : "${lib.makeBinPath [ xsel ]}"
 
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 5d221a9c70c2..a6d15b589b0d 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -181,8 +181,6 @@ stdenv.mkDerivation {
       # wrapFirefox expects "$out/lib" instead of "$out/usr/lib"
       ln -s "$out/usr/lib" "$out/lib"
 
-      gappsWrapperArgs+=(--argv0 "$out/bin/.firefox-wrapped")
-
       # See: https://github.com/mozilla/policy-templates/blob/master/README.md
       mkdir -p "$out/lib/firefox-bin-${version}/distribution";
       ln -s ${policiesJson} "$out/lib/firefox-bin-${version}/distribution/policies.json";
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 1630a8612bb1..572b85bd9bcf 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -188,8 +188,6 @@ stdenv.mkDerivation {
       # wrapThunderbird expects "$out/lib" instead of "$out/usr/lib"
       ln -s "$out/usr/lib" "$out/lib"
 
-      gappsWrapperArgs+=(--argv0 "$out/bin/.thunderbird-wrapped")
-
       # See: https://github.com/mozilla/policy-templates/blob/master/README.md
       mkdir -p "$out/lib/thunderbird-bin-${version}/distribution";
       ln -s ${policiesJson} "$out/lib/thunderbird-bin-${version}/distribution/policies.json";
diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
index a2d0d73f7903..8551e00f020e 100644
--- a/pkgs/applications/office/foliate/default.nix
+++ b/pkgs/applications/office/foliate/default.nix
@@ -19,9 +19,8 @@ stdenv.mkDerivation rec {
     patchShebangs build-aux/meson/postinstall.py
   '';
 
-  postFixup = ''
-    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped
-    ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
+  postInstall = ''
+    ln -s "$out/bin/com.github.johnfactotum.Foliate" "$out/bin/foliate"
   '';
 
   buildInputs = [
diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 3f17e46023ab..966b5e947790 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   # need to explicitly tell autoPatchelf about it.
   postFixup = ''
     patchelf --debug --add-needed libpython${python3.pythonVersion}.so \
-      "$out/bin/.kmymoney-wrapped"
+      ${lib.getUnwrapped "$out/bin/kmymoney"}
   '';
 
   meta = {
diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
index cc749a8a96ea..26f7358c72b7 100644
--- a/pkgs/applications/office/zim/default.nix
+++ b/pkgs/applications/office/zim/default.nix
@@ -23,7 +23,6 @@ python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     makeWrapperArgs+=(--prefix XDG_DATA_DIRS : $out/share)
-    makeWrapperArgs+=(--argv0 $out/bin/.zim-wrapped)
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
index d86a08f3a1b0..6b2453369491 100644
--- a/pkgs/applications/radio/cqrlog/default.nix
+++ b/pkgs/applications/radio/cqrlog/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     libmysqlclient=$(find "${mysql57}/lib" -name "libmysqlclient.so.*" | tail -n1)
-    patchelf --add-needed "$libmysqlclient" "$out/bin/.cqrlog-wrapped"
+    patchelf --add-needed "$libmysqlclient" "${lib.getUnwrapped "$out/bin/cqrlog"}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/radio/guglielmo/default.nix b/pkgs/applications/radio/guglielmo/default.nix
index 1702f5902021..bc644775ce35 100644
--- a/pkgs/applications/radio/guglielmo/default.nix
+++ b/pkgs/applications/radio/guglielmo/default.nix
@@ -42,7 +42,8 @@ mkDerivation rec {
 
   postFixup = ''
     # guglielmo opens SDR libraries at run time
-    patchelf --add-rpath "${airspy}/lib:${librtlsdr}/lib" $out/bin/.guglielmo-wrapped
+    patchelf --add-rpath "${airspy}/lib:${librtlsdr}/lib" \
+      "${lib.getUnwrapped "$out/bin/guglielmo"}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/science/astronomy/phd2/default.nix b/pkgs/applications/science/astronomy/phd2/default.nix
index 52049302a27b..d53d6a7e539b 100644
--- a/pkgs/applications/science/astronomy/phd2/default.nix
+++ b/pkgs/applications/science/astronomy/phd2/default.nix
@@ -32,11 +32,6 @@ stdenv.mkDerivation rec {
     "-DOPENSOURCE_ONLY=1"
   ];
 
-  # Fix broken wrapped name scheme by moving wrapped binary to where wrapper expects it
-  postFixup = ''
-    mv $out/bin/.phd2.bin-wrapped $out/bin/.phd2-wrapped.bin
-  '';
-
   meta = with lib; {
     homepage = "https://openphdguiding.org/";
     description = "Telescope auto-guidance application";
diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 261368272b3f..d94e61658f9b 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -120,7 +120,6 @@ let
 
       for f in **/*.t; do
         substituteInPlace 2>/dev/null "$f" \
-          --replace '*/hg:' '*/*hg*:' \${/* paths emitted by our wrapped hg look like ..hg-wrapped-wrapped */""}
           --replace '"$PYTHON" "$BINDIR"/hg' '"$BINDIR"/hg' ${/* 'hg' is a wrapper; don't run using python directly */""}
       done
     '';
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index b19f17275ad6..a926ee0892b5 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -83,14 +83,15 @@ stdenv.mkDerivation rec {
   postInstall = ''
     # Don't use wrapProgram or the wrapper will duplicate the --search
     # arguments every restart
-    mv "$out/bin/awesome" "$out/bin/.awesome-wrapped"
-    makeWrapper "$out/bin/.awesome-wrapped" "$out/bin/awesome" \
+    original="${lib.getUnwrapped "$out/bin/awesome"}"
+    install -Dm755 "$out/bin/awesome" "$original"
+    makeWrapper "$original" "$out/bin/awesome" \
       --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --add-flags '--search ${luaEnv}/lib/lua/${lua.luaversion}' \
       --add-flags '--search ${luaEnv}/share/lua/${lua.luaversion}' \
       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
 
-    wrapProgram $out/bin/awesome-client \
+    wrapProgram "$out/bin/awesome-client" \
       --prefix PATH : "${which}/bin"
   '';
 
diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
index f132c86c5e8b..dc95ea3880d7 100755
--- a/pkgs/common-updater/scripts/mark-broken
+++ b/pkgs/common-updater/scripts/mark-broken
@@ -18,8 +18,6 @@
 #   - Any attrs which failed for any reason will be written to `failed-marks.txt`.
 #     Those attrs will likely need manual attention as disablement will likely be conditional.
 
-scriptName=mark-broken # do not use the .wrapped name
-
 failMark() {
         local attr=$1
         shift 1
@@ -29,11 +27,11 @@ failMark() {
 }
 
 usage() {
-    echo "Usage: $scriptName <attrs>"
+    echo "Usage: $0 <attrs>"
 }
 
 if (( "${#@}" < 1 )); then
-    echo "$scriptName: Too few arguments"
+    echo "$0: Too few arguments"
     usage
     exit 1
 fi
diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index 480fb7b2265c..ef4752a24d0e 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -1,15 +1,13 @@
 #!/usr/bin/env bash
 set -e
 
-scriptName=update-source-version # do not use the .wrapped name
-
 die() {
-    echo "$scriptName: error: $1" >&2
+    echo "$0: error: $1" >&2
     exit 1
 }
 
 usage() {
-    echo "Usage: $scriptName <attr> <version> [<new-source-hash>] [<new-source-url>]"
+    echo "Usage: $0 <attr> <version> [<new-source-hash>] [<new-source-url>]"
     echo "                              [--version-key=<version-key>] [--source-key=<source-key>]"
     echo "                              [--system=<system>] [--file=<file-to-update>] [--rev=<revision>]"
     echo "                              [--ignore-same-hash] [--print-changes]"
@@ -49,7 +47,7 @@ for arg in "$@"; do
             exit 0
         ;;
         --*)
-            echo "$scriptName: Unknown argument: $arg"
+            echo "$0: Unknown argument: $arg"
             usage
             exit 1
         ;;
@@ -68,13 +66,13 @@ newUrl=${args[3]}
 importTree="(let tree = import ./.; in if builtins.isFunction tree then tree {} else tree)"
 
 if (( "${#args[*]}" < 2 )); then
-    echo "$scriptName: Too few arguments"
+    echo "$0: Too few arguments"
     usage
     exit 1
 fi
 
 if (( "${#args[*]}" > 4 )); then
-    echo "$scriptName: Too many arguments"
+    echo "$0: Too many arguments"
     usage
     exit 1
 fi
@@ -140,7 +138,7 @@ if [[ -z "$oldVersion" ]]; then
 fi
 
 if [[ "$oldVersion" = "$newVersion" ]]; then
-    echo "$scriptName: New version same as old version, nothing to do." >&2
+    echo "$0: New version same as old version, nothing to do." >&2
     if [ -n "$printChanges" ]; then
         printf '[]\n'
     fi
diff --git a/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch b/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
deleted file mode 100644
index cdc8245ce5b5..000000000000
--- a/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
+++ /dev/null
@@ -1,114 +0,0 @@
-From 29ec6fada935ef966e5859082435ed57daa9522d Mon Sep 17 00:00:00 2001
-From: Samuel Dionne-Riel <samuel@dionne-riel.com>
-Date: Tue, 16 Mar 2021 15:03:59 -0400
-Subject: [PATCH] [NixOS] Unwrap executable name for .desktop search
-
-Why is this necessary even though -a "$0" is used in the wrapper?
-Because it's completely bypassing argv0! This looks at the executable
-file in-use according to the kernel!
-
-Wrappers cannot affect the `/proc/.../exe` symlink!
-
-Co-authored-by: Yaroslav Bolyukin <iam@lach.pw>
----
- src/nixos_utils.h     | 41 +++++++++++++++++++++++++++++++++++++++++
- src/service_utils.h   |  4 +++-
- src/waylandwindow.cpp |  5 ++++-
- 3 files changed, 48 insertions(+), 2 deletions(-)
- create mode 100644 src/nixos_utils.h
-
-diff --git a/src/nixos_utils.h b/src/nixos_utils.h
-new file mode 100644
-index 0000000..726065d
---- /dev/null
-+++ b/src/nixos_utils.h
-@@ -0,0 +1,41 @@
-+#ifndef NIXOS_UTILS_H
-+#define NIXOS_UTILS_H
-+
-+// kwin
-+#include <kwinglobals.h>
-+
-+namespace KWin
-+{
-+
-+static QString unwrapExecutablePath(const QString &in_executablePath)
-+{
-+    // NixOS fixes many packaging issues through "wrapper" scripts that manipulates the environment or does
-+    // miscellaneous trickeries and mischievous things to make the programs work.
-+    // In turn, programs often employs different mischievous schemes and trickeries to do *other things.
-+    // It often happens that they conflict.
-+    // Here, `kwin` tries to detect the .desktop file for a given process.
-+    // `kwin` followed the process `/proc/.../exe` up to the actual binary running.
-+    // It normally would be fine, e.g. /usr/bin/foobar is what's in the desktop file.
-+    // But it's not the truth here! It's extremely likely the resolved path is /nix/store/.../bin/.foobar-wrapped
-+    // rather than what the desktop file points to, something like /nix/store/.../bin/foobar !!
-+    // Since the wrappers for Nixpkgs *always* prepend a dot and append -wrapped, we assume here that we can keep
-+    // `/^(.*)\/\.([^/]*)-wrapped/` until the (equivalent) regex does not match.
-+    // This should canonicalize the wrapper name to the expected name to look for in the desktop file.
-+
-+    // Use a copy of the const string
-+    QString executablePath(in_executablePath);
-+
-+    // While the parts needed are present, "unwrap" one layer of wrapper names.
-+    while (executablePath.endsWith("-wrapped") && executablePath[executablePath.lastIndexOf("/")+1] == QChar('.')) {
-+        // Approximately equivalent to s/-wrapped$//
-+        executablePath.remove(executablePath.length() - 8, 8);
-+        // Approximately equivalent to s;/\.;/;
-+        executablePath.remove(executablePath.lastIndexOf("/")+1, 1);
-+    }
-+
-+    return executablePath;
-+}
-+
-+}// namespace
-+
-+#endif // NIXOS_UTILS_H
-diff --git a/src/utils/serviceutils.h b/src/utils/serviceutils.h
-index 8a70c1f..475b15d 100644
---- a/src/utils/serviceutils.h
-+++ b/src/utils/serviceutils.h
-@@ -19,6 +19,7 @@
- #include <QLoggingCategory>
- //KF
- #include <KApplicationTrader>
-+#include "nixos_utils.h"
- 
- namespace KWin
- {
-@@ -26,8 +27,9 @@ namespace KWin
- const static QString s_waylandInterfaceName = QStringLiteral("X-KDE-Wayland-Interfaces");
- const static QString s_dbusRestrictedInterfaceName = QStringLiteral("X-KDE-DBUS-Restricted-Interfaces");
- 
--static QStringList fetchProcessServiceField(const QString &executablePath, const QString &fieldName)
-+static QStringList fetchProcessServiceField(const QString &in_executablePath, const QString &fieldName)
- {
-+    const QString executablePath = unwrapExecutablePath(in_executablePath);
-     // needed to be able to use the logging category in a header static function
-     static QLoggingCategory KWIN_UTILS ("KWIN_UTILS", QtWarningMsg);
-     const auto servicesFound = KApplicationTrader::query([&executablePath] (const KService::Ptr &service) {
-diff --git a/src/waylandwindow.cpp b/src/waylandwindow.cpp
-index fd2c0c1..ae8cf96 100644
---- a/src/waylandwindow.cpp
-+++ b/src/waylandwindow.cpp
-@@ -10,6 +10,7 @@
- #include "screens.h"
- #include "wayland_server.h"
- #include "workspace.h"
-+#include "nixos_utils.h"
- 
- #include <KWaylandServer/display.h>
- #include <KWaylandServer/clientbuffer.h>
-@@ -173,7 +174,9 @@ void WaylandWindow::updateIcon()
- 
- void WaylandWindow::updateResourceName()
- {
--    const QFileInfo fileInfo(surface()->client()->executablePath());
-+    const QString in_path = surface()->client()->executablePath();
-+    const QString path = unwrapExecutablePath(in_path);
-+    const QFileInfo fileInfo(path);
-     if (fileInfo.exists()) {
-         const QByteArray executableFileName = fileInfo.fileName().toUtf8();
-         setResourceClass(executableFileName, executableFileName);
--- 
-2.32.0
diff --git a/pkgs/desktops/plasma-5/kwin/0003-plugins-qpa-allow-using-nixos-wrapper.patch b/pkgs/desktops/plasma-5/kwin/0003-plugins-qpa-allow-using-nixos-wrapper.patch
deleted file mode 100644
index 50c7cef3f8cd..000000000000
--- a/pkgs/desktops/plasma-5/kwin/0003-plugins-qpa-allow-using-nixos-wrapper.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 8d49f5ef8692c352a62f4f8b1bc68e6e210bbee6 Mon Sep 17 00:00:00 2001
-From: Yaroslav  Bolyukin <iam@lach.pw>
-Date: Wed, 23 Dec 2020 18:02:14 +0300
-Subject: [PATCH 3/3] plugins/qpa: allow using nixos wrapper
-
-Signed-off-by: Yaroslav  Bolyukin <iam@lach.pw>
----
- src/plugins/qpa/main.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/plugins/qpa/main.cpp b/src/plugins/qpa/main.cpp
-index efd236b..a69c046 100644
---- a/src/plugins/qpa/main.cpp
-+++ b/src/plugins/qpa/main.cpp
-@@ -23,7 +23,7 @@ public:
- QPlatformIntegration *KWinIntegrationPlugin::create(const QString &system, const QStringList &paramList)
- {
-     Q_UNUSED(paramList)
--    if (!QCoreApplication::applicationFilePath().endsWith(QLatin1String("kwin_wayland")) && !qEnvironmentVariableIsSet("KWIN_FORCE_OWN_QPA")) {
-+    if (!QCoreApplication::applicationFilePath().endsWith(QLatin1String("kwin_wayland")) && !QCoreApplication::applicationFilePath().endsWith(QLatin1String(".kwin_wayland-wrapped")) && !qEnvironmentVariableIsSet("KWIN_FORCE_OWN_QPA")) {
-         // Not KWin
-         return nullptr;
-     }
--- 
-2.29.2
-
diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
index 74c6b1b7faa5..00cc46821036 100644
--- a/pkgs/desktops/plasma-5/kwin/default.nix
+++ b/pkgs/desktops/plasma-5/kwin/default.nix
@@ -46,8 +46,6 @@ mkDerivation {
   patches = [
     ./0001-follow-symlinks.patch
     ./0002-xwayland.patch
-    ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
-    ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     # Pass special environments through arguemnts to `kwin_wayland`, bypassing
     # ld.so(8) environment stripping due to `kwin_wayland`'s capabilities.
     # We need this to have `TZDIR` correctly set for `plasmashell`, or
diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
index f9b593398259..f7637c67b3b2 100644
--- a/pkgs/development/compilers/factor-lang/factor98.nix
+++ b/pkgs/development/compilers/factor-lang/factor98.nix
@@ -72,7 +72,7 @@ let
         passthru.runtimeLibs = runtimeLibs ++ interpreter.runtimeLibs;
       }
       (wrapFactorScript {
-        from = "${interpreter}/lib/factor/.factor.wrapped";
+        from = lib.getUnwrapped "${interpreter}/lib/factor/factor";
         to = "$out/bin/factor";
         runtimeLibs = (runtimeLibs ++ interpreter.runtimeLibs);
       });
@@ -81,7 +81,7 @@ let
   wrapLocalFactor = writeScriptBin "wrapFactor" ''
     #!${runtimeShell}
     ${wrapFactorScript { from = "./factor"; inherit runtimeLibs; }}
-    ln -sf factor.image .factor-wrapped.image
+    ln -sf factor.image ${lib.getUnwrapped "factor.image"}
   '';
   rev = "7999e72aecc3c5bc4019d43dc4697f49678cc3b4";
   version = "0.98";
@@ -178,11 +178,12 @@ stdenv.mkDerivation {
 
     # Create a wrapper in bin/ and lib/factor/
     ${wrapFactorScript { from = "$out/lib/factor/factor"; inherit runtimeLibs; }}
-    mv $out/lib/factor/factor.image $out/lib/factor/.factor-wrapped.image
-    cp $out/lib/factor/factor $out/bin/
+    original="${lib.getUnwrapped "$out/lib/factor/factor.image"}"
+    install -D "$out/lib/factor/factor.image" "$original"
+    cp "$out/lib/factor/factor" "$out/bin/"
 
     # Emacs fuel expects the image being named `factor.image` in the factor base dir
-    ln -s $out/lib/factor/.factor-wrapped.image $out/lib/factor/factor.image
+    ln -sf "$original" "$out/lib/factor/factor.image"
 
     # install fuel mode for emacs
     mkdir -p $out/share/emacs/site-lisp
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 01b219714382..28055d739475 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage {
     stdenv.hostPlatform.parsed.kernel.execFormat == lib.systems.parse.execFormats.elf;
   installCheckPhase = ''
     runHook preInstallCheck
-    readelf -a $out/bin/.cargo-wrapped | grep -F 'Shared library: [libcurl.so'
+    readelf -a "${lib.getUnwrapped "$out/bin/cargo"}" | grep -F 'Shared library: [libcurl.so'
     runHook postInstallCheck
   '';
 
diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
index 5941ff4a6b98..6df47f2a3589 100644
--- a/pkgs/development/interpreters/lua-5/wrap.sh
+++ b/pkgs/development/interpreters/lua-5/wrap.sh
@@ -26,8 +26,8 @@ buildLuaPath() {
 }
 
 # with an executable shell script which will set some environment variables
-# and then call into the original binary (which has been given a .wrapped suffix).
-# luaPath is a list of directories
+# and then call into the original binary (which has been moved into a hidden
+# directory). luaPath is a list of directories
 wrapLuaProgramsIn() {
   local dir="$1"
   local luaPath="$2"
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 6a19a2152419..5622773d0039 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -28,15 +28,11 @@ makeSetupHook {
           }
         '';
 
-        # This preamble does two things:
-        # * Sets argv[0] to the original application's name; otherwise it would be .foo-wrapped.
-        #   Python doesn't support `exec -a`.
-        # * Adds all required libraries to sys.path via `site.addsitedir`. It also handles *.pth files.
+        # This preamble adds all required libraries to sys.path via
+        # `site.addsitedir`. It also handles *.pth files.
         preamble = ''
-          import sys
           import site
           import functools
-          sys.argv[0] = '"'$(readlink -f "$f")'"'
           functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo())
         '';
 
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..a6498bba947c 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -37,8 +37,8 @@ patchPythonScript() {
 
 # Transforms any binaries generated by the setup.py script, replacing them
 # with an executable shell script which will set some environment variables
-# and then call into the original binary (which has been given a .wrapped
-# suffix).
+# and then call into the original binary (which has been moved into a hidden
+# directory).
 wrapPythonProgramsIn() {
     local dir="$1"
     local pythonPath="$2"
diff --git a/pkgs/development/interpreters/self/default.nix b/pkgs/development/interpreters/self/default.nix
index 58cac6bbe9b1..6ee019c35fe5 100644
--- a/pkgs/development/interpreters/self/default.nix
+++ b/pkgs/development/interpreters/self/default.nix
@@ -24,15 +24,15 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake makeWrapper ];
   buildInputs = [ ncurses libX11 libXext ];
 
-  selfWrapper = ./self;
-
   installPhase = ''
-    mkdir -p "$out"/bin
-    cp ./vm/Self "$out"/bin/Self.wrapped
-    mkdir -p "$out"/share/self
-    cp -r ../objects "$out"/share/self/
-    makeWrapper $selfWrapper $out/bin/Self \
-      --set SELF_ROOT "$out"
+    runHook preInstall
+
+    export original="${lib.getUnwrapped "$out/bin/Self"}"
+    install -Dm755 ./vm/Self "$original"
+    find ../objects -type f | xargs install -Dt "$out"/share/self
+    substituteAll '${./self}' "$out/bin/Self"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/interpreters/self/self b/pkgs/development/interpreters/self/self
index d504682086b0..a26f28b20632 100755
--- a/pkgs/development/interpreters/self/self
+++ b/pkgs/development/interpreters/self/self
@@ -1,18 +1,18 @@
-#! /usr/bin/env bash
+#! @runtimeShell@
 
 export SELF_HOME="$HOME/.local/share/self"
 if [ -n "$XDG_DATA_HOME" ]
   then export SELF_HOME="$XDG_DATA_HOME/self"
 fi
 
-if [ ! -d $SELF_HOME ]; then
-  mkdir -p $SELF_HOME
+if [ ! -d "$SELF_HOME" ]; then
+  mkdir -p "$SELF_HOME"
 fi
 
-if [ ! -d $SELF_HOME/objects ]; then
-  mkdir -p $SELF_HOME/objects
-  cp -r $SELF_ROOT/share/self/objects/* $SELF_HOME/objects
-  chmod -R +w $SELF_HOME/objects
+if [ ! -d "$SELF_HOME/objects" ]; then
+  mkdir -p "$SELF_HOME/objects"
+  cp -r '@out@/share/self/objects/'* "$SELF_HOME/objects"
+  chmod -R +w "$SELF_HOME/objects"
 fi
 
-exec $SELF_ROOT/bin/Self.wrapped "$@"
+exec '@original@' "$@"
diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland-app_id.patch b/pkgs/development/libraries/qt-5/modules/qtwayland-app_id.patch
deleted file mode 100644
index 24d081aa602b..000000000000
--- a/pkgs/development/libraries/qt-5/modules/qtwayland-app_id.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-Ensure that the correct `app_id` for Wayland is set. The upstream implementation
-uses `QFileInfo::baseName()`[1] which strips everything away after the first dot.
-This means that `.foo-wrapped` has an empty `app_id` because `baseName` returns
-an empty string in this case.
-
-The patch basically checks whether the program has the form `.foo-wrapped` (i.e. got
-wrapped by `makeWrapper`) and if that's the case, `foo` will be the correct `app_id`.
-
-[1] https://doc.qt.io/qt-5/qfileinfo.html#baseName
-
-diff --git a/src/client/qwaylandwindow.cpp b/src/client/qwaylandwindow.cpp
-index ba881cb..b3fd031 100644
---- a/src/client/qwaylandwindow.cpp
-+++ b/src/client/qwaylandwindow.cpp
-@@ -167,7 +167,20 @@ void QWaylandWindow::initWindow()
-                                                                                  Qt::SkipEmptyParts);
- 
-                 if (domainName.isEmpty()) {
--                    mShellSurface->setAppId(fi.baseName());
-+                    auto baseName = fi.baseName();
-+                    if (baseName.isEmpty()) {
-+                        auto fileName = fi.fileName();
-+                        if (fileName.endsWith("-wrapped") && fileName.startsWith(".")) {
-+                            do {
-+                                auto len = fileName.length();
-+                                fileName = fileName.right(len - 1);
-+                                fileName = fileName.left(len - 9);
-+                            } while (fileName.endsWith("-wrapped") && fileName.startsWith("."));
-+                            mShellSurface->setAppId(fileName);
-+                        }
-+                    } else {
-+                        mShellSurface->setAppId(baseName);
-+                    }
-                 } else {
-                     QString appId;
-                     for (int i = 0; i < domainName.count(); ++i)
diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index 851e4ad6966b..1bd1adedaf04 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -6,10 +6,4 @@ qtModule {
   buildInputs = [ wayland ];
   nativeBuildInputs = [ pkg-config ];
   outputs = [ "out" "dev" "bin" ];
-  patches = [
-    # NixOS-specific, ensure that app_id is correctly determined for
-    # wrapped executables from `wrapQtAppsHook` (see comment in patch for further
-    # context).  Beware: shared among different Qt5 versions.
-    ./qtwayland-app_id.patch
-  ];
 }
diff --git a/pkgs/development/libraries/vapoursynth/plugin-interface.nix b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
index 064893a3dbcd..adf6d6c4e8ca 100644
--- a/pkgs/development/libraries/vapoursynth/plugin-interface.nix
+++ b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
@@ -86,8 +86,8 @@ runCommand "${vapoursynth.name}-with-plugins" {
   done
 
   for binaryFile in \
-      ${python3.sitePackages}/vapoursynth${ext} \
-      bin/.vspipe-wrapped
+      '${python3.sitePackages}/vapoursynth${ext}' \
+      '${lib.getUnwrapped "bin/vspipe"}'
   do
       old_rpath=$(patchelf --print-rpath ${vapoursynth}/$binaryFile)
       new_rpath="''${old_rpath//"${vapoursynth}"/"$out"}"
@@ -109,6 +109,6 @@ runCommand "${vapoursynth.name}-with-plugins" {
       libvapoursynth-script${ext}.0.0.0 \
       $out/lib/libvapoursynth-script${ext}.0
 
-  makeWrapper $out/bin/.vspipe-wrapped $out/bin/vspipe \
-      --prefix PYTHONPATH : $out/${python3.sitePackages}
+  wrapProgram "$out/bin/vspipe" \
+      --prefix PYTHONPATH : "$out/${python3.sitePackages}"
 ''
diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
index 7a494e55d8c6..1e54b38d0818 100644
--- a/pkgs/development/python-modules/databricks-connect/default.nix
+++ b/pkgs/development/python-modules/databricks-connect/default.nix
@@ -31,11 +31,6 @@ buildPythonPackage rec {
       --replace "py4j==0.10.9" "py4j"
   '';
 
-  preFixup = ''
-    substituteInPlace "$out/bin/find-spark-home" \
-      --replace find_spark_home.py .find_spark_home.py-wrapped
-  '';
-
   pythonImportsCheck = [ "pyspark" "six" "py4j" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 59a1dddc22bf..94f596fe380c 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -44,8 +44,6 @@ buildPythonPackage rec {
     } // lib.optionalAttrs dolphinIntegration {
       kdialog = "${plasma5Packages.kdialog}/bin/kdialog";
     }))
-    # the executable shouldn't be called .mat2-wrapped
-    ./executable-name.patch
     # hardcode path to mat2 executable
     ./tests.patch
     # fix gobject-introspection typelib path for Nautilus extension
diff --git a/pkgs/development/python-modules/mat2/executable-name.patch b/pkgs/development/python-modules/mat2/executable-name.patch
deleted file mode 100644
index 6eee0a949400..000000000000
--- a/pkgs/development/python-modules/mat2/executable-name.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/mat2 b/mat2
-index 3b77e1e..b99a633 100755
---- a/mat2
-+++ b/mat2
-@@ -46,7 +46,7 @@ def __check_file(filename: str, mode: int = os.R_OK) -> bool:
- 
- 
- def create_arg_parser() -> argparse.ArgumentParser:
--    parser = argparse.ArgumentParser(description='Metadata anonymisation toolkit 2')
-+    parser = argparse.ArgumentParser(description='Metadata anonymisation toolkit 2', prog='mat2')
- 
-     parser.add_argument('-V', '--verbose', action='store_true',
-                         help='show more verbose status information')
diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
index d35092f159fa..42534ddcbe22 100644
--- a/pkgs/development/tools/build-managers/bloop/default.nix
+++ b/pkgs/development/tools/build-managers/bloop/default.nix
@@ -49,14 +49,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -D -m 0755 ${bloop-binary} $out/.bloop-wrapped
-
-    makeWrapper $out/.bloop-wrapped $out/bin/bloop
+    install -D -m 0755 "${bloop-binary}" "$out/bin/bloop"
+    wrapProgram "$out/bin/bloop"
 
     #Install completions
-    installShellCompletion --name bloop --bash ${bloop-bash}
-    installShellCompletion --name _bloop --zsh ${bloop-zsh}
-    installShellCompletion --name bloop.fish --fish ${bloop-fish}
+    installShellCompletion --name bloop --bash "${bloop-bash}"
+    installShellCompletion --name _bloop --zsh "${bloop-zsh}"
+    installShellCompletion --name bloop.fish --fish "${bloop-fish}"
 
     runHook postInstall
   '';
diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 866fa303148a..fdfd767cee5f 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -88,7 +88,7 @@ python3.pkgs.buildPythonApplication rec {
     pushd $out/bin
     # undo shell wrapper as meson tools are called with python
     for i in *; do
-      mv ".$i-wrapped" "$i"
+      mv "${lib.getUnwrapped "$i"}" "$i"
     done
     popd
 
diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index e654c32bd56f..b315d8281d47 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -20,9 +20,8 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    install -Dm555 "$src" "$out/bin/.mill-wrapped"
-    # can't use wrapProgram because it sets --argv0
-    makeWrapper "$out/bin/.mill-wrapped" "$out/bin/mill" \
+    install -Dm555 "$src" "$out/bin/mill"
+    wrapProgram "$out/bin/mill" \
       --prefix PATH : "${jre}/bin" \
       --set JAVA_HOME "${jre}"
     runHook postInstall
diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
index 178bb9b3d059..c9c4a49f0907 100644
--- a/pkgs/development/tools/misc/arcanist/default.nix
+++ b/pkgs/development/tools/misc/arcanist/default.nix
@@ -9,10 +9,7 @@
 , python3
 }:
 
-# Make a custom wrapper. If `wrapProgram` is used, arcanist thinks .arc-wrapped is being
-# invoked and complains about it being an unknown toolset. We could use `makeWrapper`, but
-# then we’d need to still craft a script that does the `php libexec/arcanist/bin/...` dance
-# anyway... So just do everything at once.
+# Make a custom wrapper that does `php libexec/arcanist/bin/...`
 let makeArcWrapper = toolset: ''
   cat << WRAPPER > $out/bin/${toolset}
   #!$shell -e
diff --git a/pkgs/development/tools/misc/ccls/default.nix b/pkgs/development/tools/misc/ccls/default.nix
index a401fc47eac9..c7d7c8aaf13b 100644
--- a/pkgs/development/tools/misc/ccls/default.nix
+++ b/pkgs/development/tools/misc/ccls/default.nix
@@ -25,10 +25,10 @@ stdenv.mkDerivation rec {
   shell = runtimeShell;
 
   postFixup = ''
-    export wrapped=".ccls-wrapped"
-    mv $out/bin/ccls $out/bin/$wrapped
-    substituteAll ${./wrapper} $out/bin/ccls
-    chmod --reference=$out/bin/$wrapped $out/bin/ccls
+    export original="${lib.getUnwrapped "$out/bin/ccls"}"
+    install -Dm755 "$out/bin/ccls" "$original"
+    substituteAll '${./wrapper}' "$out/bin/ccls"
+    chmod --reference="$original" "$out/bin/ccls"
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/tools/misc/ccls/wrapper b/pkgs/development/tools/misc/ccls/wrapper
index 294b60893a3f..44083c37e748 100644
--- a/pkgs/development/tools/misc/ccls/wrapper
+++ b/pkgs/development/tools/misc/ccls/wrapper
@@ -6,4 +6,4 @@ printf -v extraArgs ',\"%s\"' \
   ${NIX_CFLAGS_COMPILE}
 initString="--init={\"clang\":{\"extraArgs\":[${extraArgs:1}],\"resourceDir\":\"@clang@/resource-root\"}}"
 
-exec -a "$0" "@out@/bin/@wrapped@" "${initString}" "$@"
+exec "@original@" "${initString}" "$@"
diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
index 1d25dc8c6e0d..e72d70c6952a 100644
--- a/pkgs/development/tools/misc/help2man/default.nix
+++ b/pkgs/development/tools/misc/help2man/default.nix
@@ -32,15 +32,16 @@ stdenv.mkDerivation rec {
   # We don't use makeWrapper here because it uses substitutions our
   # bootstrap shell can't handle.
   postInstall = ''
-    mv $out/bin/help2man $out/bin/.help2man-wrapped
-    cat > $out/bin/help2man <<EOF
+    original="${lib.getUnwrapped "$out/bin/help2man"}"
+    install -Dm755 "$out/bin/help2man" "$original"
+    cat > "$out/bin/help2man" <<EOF
     #! $SHELL -e
     export PERL5LIB=\''${PERL5LIB:+:}${perlPackages.LocaleGettext}/${perlPackages.perl.libPrefix}
     ${lib.optionalString stdenv.hostPlatform.isCygwin
         ''export PATH=\''${PATH:+:}${gettext}/bin''}
-    exec -a \$0 $out/bin/.help2man-wrapped "\$@"
+    exec "$original" "\$@"
     EOF
-    chmod +x $out/bin/help2man
+    chmod +x "$out/bin/help2man"
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/tools/ocaml/opam/1.2.2.nix b/pkgs/development/tools/ocaml/opam/1.2.2.nix
index 60804684ccbc..edc59d32926c 100644
--- a/pkgs/development/tools/ocaml/opam/1.2.2.nix
+++ b/pkgs/development/tools/ocaml/opam/1.2.2.nix
@@ -72,13 +72,9 @@ in stdenv.mkDerivation {
   # Dirty, but apparently ocp-build requires a TERM
   makeFlags = ["TERM=screen"];
 
-  # change argv0 to "opam" as a workaround for
-  # https://github.com/ocaml/opam/issues/2142
   postInstall = ''
-    mv $out/bin/opam $out/bin/.opam-wrapped
-    makeWrapper $out/bin/.opam-wrapped $out/bin/opam \
-      --argv0 "opam" \
-      --suffix PATH : ${aspcud}/bin:${unzip}/bin:${curl}/bin
+    wrapProgram "$out/bin/opam" \
+      --suffix PATH : "${aspcud}/bin:${unzip}/bin:${curl}/bin"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index 2108ba284040..1a9703e8dd49 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -116,12 +116,11 @@ in stdenv.mkDerivation {
   # change argv0 to "opam" as a workaround for
   # https://github.com/ocaml/opam/issues/2142
   postInstall = ''
-    mv $out/bin/opam $out/bin/.opam-wrapped
-    makeWrapper $out/bin/.opam-wrapped $out/bin/opam \
+    wrapProgram "$out/bin/opam" \
       --argv0 "opam" \
-      --suffix PATH : ${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.isLinux "${bubblewrap}/bin:"}${getconf}/bin \
+      --suffix PATH : "${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.isLinux "${bubblewrap}/bin:"}${getconf}/bin" \
       --set OPAM_USER_PATH_RO /run/current-system/sw/bin:/nix/
-    $out/bin/opam-installer --prefix=$installer opam-installer.install
+    "$out/bin/opam-installer" --prefix=$installer opam-installer.install
   '';
 
   doCheck = false;
diff --git a/pkgs/development/tools/ocaml/opam/opam.nix.pl b/pkgs/development/tools/ocaml/opam/opam.nix.pl
index 2e816da8cc4d..12809c65b484 100755
--- a/pkgs/development/tools/ocaml/opam/opam.nix.pl
+++ b/pkgs/development/tools/ocaml/opam/opam.nix.pl
@@ -111,12 +111,11 @@ print <<'EOF';
   # change argv0 to "opam" as a workaround for
   # https://github.com/ocaml/opam/issues/2142
   postInstall = ''
-    mv $out/bin/opam $out/bin/.opam-wrapped
-    makeWrapper $out/bin/.opam-wrapped $out/bin/opam \
+    wrapProgram "$out/bin/opam" \
       --argv0 "opam" \
-      --suffix PATH : ${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.isLinux "${bubblewrap}/bin:"}${getconf}/bin \
+      --suffix PATH : "${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.isLinux "${bubblewrap}/bin:"}${getconf}/bin" \
       --set OPAM_USER_PATH_RO /run/current-system/sw/bin:/nix/
-    $out/bin/opam-installer --prefix=$installer opam-installer.install
+    "$out/bin/opam-installer" --prefix=$installer opam-installer.install
   '';
 
   doCheck = false;
diff --git a/pkgs/games/unnethack/default.nix b/pkgs/games/unnethack/default.nix
index 03928ff48f4c..90ae6d408a60 100644
--- a/pkgs/games/unnethack/default.nix
+++ b/pkgs/games/unnethack/default.nix
@@ -36,13 +36,13 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postInstall = ''
-    cp -r /tmp/unnethack $out/share/unnethack/profile
-    mv $out/bin/unnethack $out/bin/.wrapped_unnethack
-    cat <<EOF >$out/bin/unnethack
+    original="${lib.getUnwrapped "$out/bin/unnethack"}"
+    install -Dm755 "$out/bin/unnethack" "$original"
+    cat <<EOF >"$out/bin/unnethack"
       #! ${stdenv.shell} -e
       if [ ! -d ~/.unnethack ]; then
         mkdir -p ~/.unnethack
-        cp -r $out/share/unnethack/profile/* ~/.unnethack
+        cp -r "$out/share/unnethack/profile/"* ~/.unnethack
         chmod -R +w ~/.unnethack
       fi
 
@@ -53,9 +53,9 @@ stdenv.mkDerivation rec {
       }
       trap cleanup EXIT
 
-      $out/bin/.wrapped_unnethack
+      "$original"
     EOF
-    chmod +x $out/bin/unnethack
+    chmod +x "$out/bin/unnethack"
   '';
 
   meta = with lib; {
diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
index 07b81ce9bc28..56e32dcde767 100644
--- a/pkgs/misc/cups/drivers/canon/default.nix
+++ b/pkgs/misc/cups/drivers/canon/default.nix
@@ -177,9 +177,9 @@ stdenv.mkDerivation rec {
       patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${stdenv.cc.cc.lib}/lib64:${stdenv.cc.libc}/lib64:$out/lib" cnpkbidir
       patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${stdenv.cc.cc.lib}/lib64:${stdenv.cc.libc}/lib64:$out/lib" cnrsdrvufr2
 
-      mv cnsetuputil2 cnsetuputil2.wrapped
+      mv cnsetuputil2 ${lib.getUnwrapped "cnsetuputil2"}
       echo "#!${runtimeShell} -e" > cnsetuputil2
-      echo "exec ${proot}/bin/proot -b $out/usr/share/cnsetuputil2:/usr/share/cnsetuputil2 -b ${coreutils}/bin/ls:/bin/ls -b ${cups}/share:/usr/share/cups $out/bin/cnsetuputil2.wrapped" > cnsetuputil2
+      echo "exec ${proot}/bin/proot -b $out/usr/share/cnsetuputil2:/usr/share/cnsetuputil2 -b ${coreutils}/bin/ls:/bin/ls -b ${cups}/share:/usr/share/cups ${lib.getUnwrapped "$out/bin/cnsetuputil2"}" > cnsetuputil2
       chmod +x cnsetuputil2
     )
 
diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 9527c156e486..27341d8106fa 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -18,11 +18,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     for f in "$out/bin/"*; do
-        # Override default argv[0] setting so LilyPond can find
-        # its Scheme libraries.
         wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
-                         --set PATH "${ghostscript}/bin" \
-                         --argv0 "$f"
+                         --set PATH "${ghostscript}/bin"
     done
   '';
 
diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
index af04476aa1d0..9657f196e979 100644
--- a/pkgs/os-specific/linux/tomb/default.nix
+++ b/pkgs/os-specific/linux/tomb/default.nix
@@ -17,12 +17,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  postPatch = ''
-    # if not, it shows .tomb-wrapped when running
-    substituteInPlace tomb \
-      --replace 'TOMBEXEC=$0' 'TOMBEXEC=tomb'
-  '';
-
   doInstallCheck = true;
   installCheckPhase = "$out/bin/tomb -h";
 
@@ -30,8 +24,8 @@ stdenv.mkDerivation rec {
     install -Dm755 tomb       $out/bin/tomb
     install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
 
-    wrapProgram $out/bin/tomb \
-      --prefix PATH : $out/bin:${lib.makeBinPath [ cryptsetup gettext gnupg pinentry util-linux e2fsprogs ]}
+    wrapProgram "$out/bin/tomb" \
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ cryptsetup gettext gnupg pinentry util-linux e2fsprogs ]}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index be7d0dfb3407..b94e2b036d9c 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -231,17 +231,10 @@ in rec {
   ceph-client = runCommand "ceph-client-${version}" {
       meta = getMeta "Tools needed to mount Ceph's RADOS Block Devices/Cephfs";
     } ''
-      mkdir -p $out/{bin,etc,${sitePackages},share/bash-completion/completions}
-      cp -r ${ceph}/bin/{ceph,.ceph-wrapped,rados,rbd,rbdmap} $out/bin
-      cp -r ${ceph}/bin/ceph-{authtool,conf,dencoder,rbdnamer,syn} $out/bin
-      cp -r ${ceph}/bin/rbd-replay* $out/bin
-      cp -r ${ceph}/sbin/mount.ceph $out/bin
-      cp -r ${ceph}/sbin/mount.fuse.ceph $out/bin
-      ln -s bin $out/sbin
-      cp -r ${ceph}/${sitePackages}/* $out/${sitePackages}
-      cp -r ${ceph}/etc/bash_completion.d $out/share/bash-completion/completions
-      # wrapPythonPrograms modifies .ceph-wrapped, so lets just update its paths
-      substituteInPlace $out/bin/ceph          --replace ${ceph} $out
-      substituteInPlace $out/bin/.ceph-wrapped --replace ${ceph} $out
+      cp -t "$out" -r '${ceph}'/{bin,'${sitePackages}',/etc/bash_completion.d}
+      # wrapPythonPrograms modifies the unwrapped ceph, so lets just update its paths
+      for i in "$out/bin/ceph" "${lib.getUnwrapped "$out/bin/ceph"}"; do
+        substituteInPlace "$i" --replace '${ceph}' "$out"
+      done
    '';
 }
diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
index 0a4dfc4bafc5..cdd2222ecb1a 100644
--- a/pkgs/tools/graphics/piglit/default.nix
+++ b/pkgs/tools/graphics/piglit/default.nix
@@ -54,16 +54,9 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  # Find data dir: piglit searches for the data directory in some places, however as it is wrapped,
-  # it search in ../lib/.piglit-wrapped, we just replace the script name with "piglit" again.
-  prePatch = ''
-    substituteInPlace piglit \
-      --replace 'script_basename_noext = os.path.splitext(os.path.basename(__file__))[0]' 'script_basename_noext = "piglit"'
-  '';
-
   postInstall = ''
-    wrapProgram $out/bin/piglit \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL libglvnd ]} \
+    wrapProgram "$out/bin/piglit" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL libglvnd ]}" \
       --prefix PATH : "${waffle}/bin"
   '';
 
diff --git a/pkgs/tools/misc/cht.sh/default.nix b/pkgs/tools/misc/cht.sh/default.nix
index b34b1ee4d517..f2e15f5e8dd7 100644
--- a/pkgs/tools/misc/cht.sh/default.nix
+++ b/pkgs/tools/misc/cht.sh/default.nix
@@ -21,9 +21,6 @@ stdenv.mkDerivation {
     sha256 = "0e9YhYcxU9t0SFeT1TjoRGTM3h1xRC528ae69tvz+a0=";
   };
 
-  # Fix ".cht.sh-wrapped" in the help message
-  postPatch = "substituteInPlace share/cht.sh.txt --replace '\${0##*/}' cht.sh";
-
   installPhase = ''
     install -m755 -D share/cht.sh.txt "$out/bin/cht.sh"
 
diff --git a/pkgs/tools/misc/execline/default.nix b/pkgs/tools/misc/execline/default.nix
index 953a08105167..0859f5b0c434 100644
--- a/pkgs/tools/misc/execline/default.nix
+++ b/pkgs/tools/misc/execline/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, skawarePackages }:
+{ lib, fetchFromGitHub, skawarePackages }:
 
 with skawarePackages;
 let
@@ -39,30 +39,31 @@ in buildPackage {
 
   postInstall = ''
     # remove all execline executables from build directory
-    rm $(find -type f -mindepth 1 -maxdepth 1 -executable)
+    find -type f -mindepth 1 -maxdepth 1 -executable -delete
     rm libexecline.*
 
-    mv doc $doc/share/doc/execline/html
-    mv examples $doc/share/doc/execline/examples
+    mv doc "$doc/share/doc/execline/html"
+    mv examples "$doc/share/doc/execline/examples"
 
-    mv $bin/bin/execlineb $bin/bin/.execlineb-wrapped
+    original="${lib.getUnwrapped "$bin/bin/execlineb"}"
+    install -D "$bin/bin/execlineb" "$original"
 
     # A wrapper around execlineb, which provides all execline
     # tools on `execlineb`’s PATH.
     # It is implemented as a C script, because on non-Linux,
     # nested shebang lines are not supported.
     # The -lskarnet has to come at the end to support static builds.
-    $CC \
+    "$CC" \
       -O \
       -Wall -Wpedantic \
-      -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
+      -D "EXECLINEB_PATH()=\"$original\"" \
       -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
       -I "${skalibs.dev}/include" \
       -L "${skalibs.lib}/lib" \
       -o "$bin/bin/execlineb" \
       ${./execlineb-wrapper.c} \
       -lskarnet
-    mkdir -p $man/share/
-    cp -vr ${manpages}/man* $man/share
+    mkdir -p "$man/share/"
+    cp -vr '${manpages}/man'* "$man/share"
   '';
 }
diff --git a/pkgs/tools/misc/unicode/default.nix b/pkgs/tools/misc/unicode/default.nix
index 967332f5fd4b..c4af40e0ed69 100644
--- a/pkgs/tools/misc/unicode/default.nix
+++ b/pkgs/tools/misc/unicode/default.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postFixup = ''
-    substituteInPlace "$out/bin/.unicode-wrapped" \
+    substituteInPlace "${lib.getUnwrapped "$out/bin/unicode"}"\
       --replace "/usr/share/unicode/UnicodeData.txt" "$ucdtxt"
   '';
 
diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
index 1f274d640dc7..3e8822ef2889 100644
--- a/pkgs/tools/networking/linux-router/default.nix
+++ b/pkgs/tools/networking/linux-router/default.nix
@@ -50,9 +50,8 @@ stdenv.mkDerivation rec {
         ++ optional (useWifiDependencies && useQrencode)       qrencode);
     in
     ''
-      mkdir -p $out/bin/ $out/.bin-wrapped
-      mv lnxrouter $out/.bin-wrapped/lnxrouter
-      makeWrapper $out/.bin-wrapped/lnxrouter $out/bin/lnxrouter --prefix PATH : ${binPath}
+      install -D -m 755 lnxrouter "$out/bin/lnxrouter"
+      wrapProgram "$out/bin/lnxrouter" --prefix PATH : "${binPath}"
     '';
 
   meta = with lib; {
diff --git a/pkgs/tools/networking/nikto/NIKTODIR-nix-wrapper-fix.patch b/pkgs/tools/networking/nikto/NIKTODIR-nix-wrapper-fix.patch
index d3caea1b26fd..182dcdb7a888 100644
--- a/pkgs/tools/networking/nikto/NIKTODIR-nix-wrapper-fix.patch
+++ b/pkgs/tools/networking/nikto/NIKTODIR-nix-wrapper-fix.patch
@@ -6,7 +6,7 @@ diff --color -ur a/program/nikto.pl b/program/nikto.pl
      my $NIKTODIR = abs_path($0);
      chomp($NIKTODIR);
 -    $NIKTODIR =~ s#[\\/]nikto.pl$##;
-+    $NIKTODIR =~ s#[\\/]bin[\\/]\.nikto-wrapped$##;
++    $NIKTODIR =~ s#[\\/]bin[\\/]\.wrapped[\\/]nikto$##;
 +
  
      # Guess user's home directory -- to support Windows
diff --git a/pkgs/tools/networking/nikto/default.nix b/pkgs/tools/networking/nikto/default.nix
index e1abcb6c140d..5df643aa2b15 100644
--- a/pkgs/tools/networking/nikto/default.nix
+++ b/pkgs/tools/networking/nikto/default.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    wrapProgram $out/bin/nikto \
-      --prefix PERL5LIB : $PERL5LIB
+    wrapProgram "$out/bin/nikto" \
+      --prefix PERL5LIB : "$PERL5LIB"
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
index ed6a817058cd..c0e3d4c884e3 100644
--- a/pkgs/tools/networking/slack-cli/default.nix
+++ b/pkgs/tools/networking/slack-cli/default.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p "$out/bin"
-    cp src/slack "$out/bin/.slack-wrapped"
+    original="${lib.getUnwrapped "$out/bin/slack"}"
+    install -D src/slack "$original"
 
     cat <<-WRAPPER > "$out/bin/slack"
     #!${runtimeShell}
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     MESSAGE
 
     export PATH=${lib.makeBinPath [ curl jq coreutils gnugrep gnused ]}:"\$PATH"
-    exec "$out/bin/.slack-wrapped" "\$@"
+    exec "$original" "\$@"
     WRAPPER
 
     chmod +x "$out/bin/slack"
diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
index 033b5e2028d1..c95762f416a2 100644
--- a/pkgs/tools/security/passage/default.nix
+++ b/pkgs/tools/security/passage/default.nix
@@ -14,12 +14,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  extraPath = lib.makeBinPath [ age git xclip ];
-
-  # Using $0 is bad, it causes --help to mention ".passage-wrapped".
   postInstall = ''
-    substituteInPlace $out/bin/passage --replace 'PROGRAM="''${0##*/}"' 'PROGRAM=passage'
-    wrapProgram $out/bin/passage --prefix PATH : $extraPath --argv0 $pname
+    wrapProgram "$out/bin/passage" --prefix PATH : "${lib.makeBinPath [ age git xclip ]}"
   '';
 
   installFlags = [ "PREFIX=$(out)" "WITH_ALLCOMP=yes" ];
