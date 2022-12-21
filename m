From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdium: add support of wayland
Date: Wed, 21 Dec 2022 08:59:04 +0000
Message-ID: <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
In-Reply-To: <207076@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076/commits/f3fbb7e5fcf02210443380d27e00d37cad6525f6
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/ferdium/default.nix    |  4 +-
 .../instant-messengers/franz/generic.nix      | 54 +++++++++++++++----
 2 files changed, 46 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 871cc33542f4..e9ac49f5c0f4 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkFranzDerivation, fetchurl, xorg }:
+{ lib, mkFranzDerivation, fetchurl, xorg, commandLineArgs ? "" }:
 
 mkFranzDerivation rec {
   pname = "ferdium";
@@ -9,6 +9,8 @@ mkFranzDerivation rec {
     sha256 = "sha256-lb3dvEaKgOnT5+YAJcYmro71soqkT/jpTjE0YMVMRUA=";
   };
 
+  inherit commandLineArgs;
+
   extraBuildInputs = [ xorg.libxshmfence ];
 
   meta = with lib; {
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 44546aabe223..6959a1a01cdc 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -2,7 +2,7 @@
 , lib
 , makeWrapper
 , wrapGAppsHook
-, autoPatchelfHook
+, patchelf
 , dpkg
 , xorg
 , atk
@@ -24,19 +24,25 @@
 , xdg-utils
 , mesa
 , libappindicator-gtk3
+, libdrm
+, libGL
+, libxkbcommon
+, wayland
+, pipewire
 }:
 
 # Helper function for building a derivation for Franz and forks.
 
-{ pname, name, version, src, meta, extraBuildInputs ? [] }:
+{ pname, name, version, src, meta, extraBuildInputs ? [], commandLineArgs ? "" }:
 
 stdenv.mkDerivation rec {
   inherit pname version src meta;
 
   # Don't remove runtime deps.
   dontPatchELF = true;
+  dontStrip = true;
 
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapGAppsHook dpkg ];
+  nativeBuildInputs = [ patchelf (wrapGAppsHook.override { inherit makeWrapper; }) dpkg ];
   buildInputs = extraBuildInputs ++ (with xorg; [
     libXi
     libXcursor
@@ -49,6 +55,10 @@ stdenv.mkDerivation rec {
     libX11
     libXtst
     libXScrnSaver
+    libxcb
+    libxkbcommon
+    libdrm
+    libGL
   ]) ++ [
     mesa #libgbm
     gtk3
@@ -66,12 +76,33 @@ stdenv.mkDerivation rec {
     cups
     expat
     stdenv.cc.cc
+    wayland
+    pipewire
   ];
+
   runtimeDependencies = [ stdenv.cc.cc.lib (lib.getLib udev) libnotify libappindicator-gtk3 ];
+  libPath = lib.makeLibraryPath buildInputs
+    + lib.optionalString (stdenv.is64bit)
+    (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs)
+    + (":" + lib.makeSearchPath "opt/${name}" [ "$out" ])
+    + (":" + lib.makeLibraryPath runtimeDependencies);
+  binpath = lib.makeBinPath buildInputs;
 
   unpackPhase = "dpkg-deb -x $src .";
 
+  buildPhase = ''
+    runHook preBuild
+    for f in chrome_crashpad_handler ${pname} chrome-sandbox ; do
+      patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${libPath}" \
+        opt/${name}/$f
+    done
+    runHook postBuild
+  '';
+
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     cp -r opt $out
     ln -s $out/opt/${name}/${pname} $out/bin
@@ -80,15 +111,16 @@ stdenv.mkDerivation rec {
     cp -r usr/share $out
     substituteInPlace $out/share/applications/${pname}.desktop \
       --replace /opt/${name}/${pname} ${pname}
+    runHook postInstall
   '';
 
-  dontWrapGApps = true;
-
-  postFixup = ''
-    # make xdg-open overrideable at runtime
-    wrapProgram $out/opt/${name}/${pname} \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDependencies}" \
-      --suffix PATH : ${xdg-utils}/bin \
-      "''${gappsWrapperArgs[@]}"
+  preFixup = ''
+    # Add command line args to wrapGApp.
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${libPath}
+      --prefix PATH : ${binpath}
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}} ${lib.escapeShellArg commandLineArgs}"
+    )
   '';
 }
