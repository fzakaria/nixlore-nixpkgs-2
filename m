From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] firefox-bin: improve formatting
Date: Fri, 07 Oct 2022 09:44:21 +0000
Message-ID: <194908.patch.558f560371fb@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908/commits/558f560371fb952bdf490a06505e6dff2d015f2a
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/darwin.nix           |   4 +-
 .../networking/browsers/firefox-bin/linux.nix | 186 +++++++++---------
 2 files changed, 97 insertions(+), 93 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/darwin.nix b/pkgs/applications/networking/browsers/firefox-bin/darwin.nix
index e0e1dadf91f0..a87ce6e02fe4 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/darwin.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/darwin.nix
@@ -59,7 +59,9 @@ in stdenv.mkDerivation {
     cp -r *.app $out/Applications
   '';
 
-  passthru.updateScript = updateScript;
+  passthru = {
+    inherit updateScript;
+  };
 
   meta = with lib; {
     changelog = "https://www.mozilla.org/en-US/firefox/${version}/releasenotes/";
diff --git a/pkgs/applications/networking/browsers/firefox-bin/linux.nix b/pkgs/applications/networking/browsers/firefox-bin/linux.nix
index 31d1ef692065..086e5fd7968c 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/linux.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/linux.nix
@@ -95,52 +95,52 @@ stdenv.mkDerivation {
 
   src = fetchurl { inherit (source) url sha256; };
 
-  libPath = lib.makeLibraryPath
-    [ stdenv.cc.cc
-      alsa-lib
-      atk
-      cairo
-      curl
-      cups
-      dbus-glib
-      dbus
-      fontconfig
-      freetype
-      gdk-pixbuf
-      glib
-      glibc
-      gtk3
-      libkrb5
-      mesa
-      libX11
-      libXScrnSaver
-      libXcomposite
-      libXcursor
-      libxcb
-      libXdamage
-      libXext
-      libXfixes
-      libXi
-      libXinerama
-      libXrender
-      libXrandr
-      libXt
-      libXtst
-      libcanberra
-      libnotify
-      libGLU libGL
-      nspr
-      nss
-      pango
-      pipewire
-      pciutils
-      heimdal
-      libpulseaudio
-      systemd
-      ffmpeg
-    ] + ":" + lib.makeSearchPathOutput "lib" "lib64" [
-      stdenv.cc.cc
-    ];
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    alsa-lib
+    atk
+    cairo
+    curl
+    cups
+    dbus-glib
+    dbus
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    glibc
+    gtk3
+    libkrb5
+    mesa
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libxcb
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXinerama
+    libXrender
+    libXrandr
+    libXt
+    libXtst
+    libcanberra
+    libnotify
+    libGLU libGL
+    nspr
+    nss
+    pango
+    pipewire
+    pciutils
+    heimdal
+    libpulseaudio
+    systemd
+    ffmpeg
+  ] + ":" + lib.makeSearchPathOutput "lib" "lib64" [
+    stdenv.cc.cc
+  ];
 
   inherit gtk3;
 
@@ -157,53 +157,55 @@ stdenv.mkDerivation {
     echo 'pref("app.update.auto", "false");' >> defaults/pref/channel-prefs.js
   '';
 
-  installPhase =
-    ''
-      mkdir -p "$prefix/usr/lib/firefox-bin-${version}"
-      cp -r * "$prefix/usr/lib/firefox-bin-${version}"
-
-      mkdir -p "$out/bin"
-      ln -s "$prefix/usr/lib/firefox-bin-${version}/firefox" "$out/bin/"
-
-      for executable in \
-        firefox firefox-bin plugin-container \
-        updater crashreporter webapprt-stub \
-        glxtest vaapitest
-      do
-        if [ -e "$out/usr/lib/firefox-bin-${version}/$executable" ]; then
-          patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-            "$out/usr/lib/firefox-bin-${version}/$executable"
-        fi
-      done
-
-      find . -executable -type f -exec \
-        patchelf --set-rpath "$libPath" \
-          "$out/usr/lib/firefox-bin-${version}/{}" \;
-
-      # wrapFirefox expects "$out/lib" instead of "$out/usr/lib"
-      ln -s "$out/usr/lib" "$out/lib"
-
-      gappsWrapperArgs+=(--argv0 "$out/bin/.firefox-wrapped")
-
-      # See: https://github.com/mozilla/policy-templates/blob/master/README.md
-      mkdir -p "$out/lib/firefox-bin-${version}/distribution";
-      ln -s ${policiesJson} "$out/lib/firefox-bin-${version}/distribution/policies.json";
-    '';
-
-  passthru.binaryName = "firefox";
-  passthru.libName = "firefox-bin-${version}";
-  passthru.execdir = "/bin";
-  passthru.ffmpegSupport = true;
-  passthru.gssSupport = true;
-  # update with:
-  # $ nix-shell maintainers/scripts/update.nix --argstr package firefox-bin-unwrapped
-  passthru.updateScript = import ./update.nix {
-    inherit pname channel lib writeScript xidel coreutils gnused gnugrep gnupg curl runtimeShell;
-    baseUrl =
-      if channel == "devedition"
-        then "https://archive.mozilla.org/pub/devedition/releases/"
-        else "https://archive.mozilla.org/pub/firefox/releases/";
+  installPhase = ''
+    mkdir -p "$prefix/usr/lib/firefox-bin-${version}"
+    cp -r * "$prefix/usr/lib/firefox-bin-${version}"
+
+    mkdir -p "$out/bin"
+    ln -s "$prefix/usr/lib/firefox-bin-${version}/firefox" "$out/bin/"
+
+    for executable in \
+      firefox firefox-bin plugin-container \
+      updater crashreporter webapprt-stub \
+      glxtest vaapitest
+    do
+      if [ -e "$out/usr/lib/firefox-bin-${version}/$executable" ]; then
+        patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+          "$out/usr/lib/firefox-bin-${version}/$executable"
+      fi
+    done
+
+    find . -executable -type f -exec \
+      patchelf --set-rpath "$libPath" \
+        "$out/usr/lib/firefox-bin-${version}/{}" \;
+
+    # wrapFirefox expects "$out/lib" instead of "$out/usr/lib"
+    ln -s "$out/usr/lib" "$out/lib"
+
+    gappsWrapperArgs+=(--argv0 "$out/bin/.firefox-wrapped")
+
+    # See: https://github.com/mozilla/policy-templates/blob/master/README.md
+    mkdir -p "$out/lib/firefox-bin-${version}/distribution";
+    ln -s ${policiesJson} "$out/lib/firefox-bin-${version}/distribution/policies.json";
+  '';
+
+  passthru = {
+    binaryName = "firefox";
+    libName = "firefox-bin-${version}";
+    execdir = "/bin";
+    ffmpegSupport = true;
+    gssSupport = true;
+    # update with:
+    # $ nix-shell maintainers/scripts/update.nix --argstr package firefox-bin-unwrapped
+    updateScript = import ./update.nix {
+      inherit pname channel lib writeScript xidel coreutils gnused gnugrep gnupg curl runtimeShell;
+      baseUrl =
+        if channel == "devedition"
+          then "https://archive.mozilla.org/pub/devedition/releases/"
+          else "https://archive.mozilla.org/pub/firefox/releases/";
+    };
   };
+
   meta = with lib; {
     changelog = "https://www.mozilla.org/en-US/firefox/${version}/releasenotes/";
     description = "Mozilla Firefox, free web browser (binary package)";
