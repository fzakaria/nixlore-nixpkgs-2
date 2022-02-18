From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase-gui: add Apple Intel support for the GUI
Date: Fri, 18 Feb 2022 00:35:37 +0000
Message-ID: <160531.patch.643e98fad43a@nixpkgs.nixlore.dev>
In-Reply-To: <160531@nixpkgs.nixlore.dev>
References: <160531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160531/commits/643e98fad43af117b53d6b3c7728fa1ecb3f9a20
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/darwin.nix |  44 +++++++++
 pkgs/tools/security/keybase/gui.nix    | 117 ++----------------------
 pkgs/tools/security/keybase/linux.nix  | 121 +++++++++++++++++++++++++
 3 files changed, 175 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/tools/security/keybase/darwin.nix
 create mode 100644 pkgs/tools/security/keybase/linux.nix

diff --git a/pkgs/tools/security/keybase/darwin.nix b/pkgs/tools/security/keybase/darwin.nix
new file mode 100644
index 000000000000..614813727874
--- /dev/null
+++ b/pkgs/tools/security/keybase/darwin.nix
@@ -0,0 +1,44 @@
+{
+  fetchurl,
+  lib,
+  stdenvNoCC,
+  undmg
+}:
+
+{
+  meta,
+  pname
+}:
+
+with lib;
+
+let
+  # Check these places for new versions:
+  # https://prerelease.keybase.io/index.html
+  version = "5.9.2";
+  versionSuffix = "20220131223535%2Ba25f15e42b";
+  fileName = "Keybase-${version}-${versionSuffix}.dmg";
+in
+  stdenvNoCC.mkDerivation {
+    inherit pname version;
+
+    src = fetchurl {
+      # Workaround for https://github.com/NixOS/nix/issues/6116.
+      name = builtins.replaceStrings ["%2B"] ["+"] fileName;
+      url = "https://s3.amazonaws.com/prerelease.keybase.io/darwin/${fileName}";
+      sha256 = "15a20d62a860d21c8c5397b6e3b36dcada6029a39649444753de59c0c9c547dd";
+    };
+    sourceRoot = ".";
+
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      mkdir -p "$out/Applications"
+      cp -r "Keybase.app" "$out/Applications"
+    '';
+
+    meta = meta // {
+      platforms = [ "x86_64-darwin" ];
+      maintainers = with maintainers; [ steinybot ];
+    };
+  }
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index f5147e17ac5e..a723901f708b 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -1,116 +1,19 @@
-{ stdenv, lib, fetchurl, alsa-lib, atk, cairo, cups, udev, libdrm, mesa
-, dbus, expat, fontconfig, freetype, gdk-pixbuf, glib, gtk3, libappindicator-gtk3
-, libnotify, nspr, nss, pango, systemd, xorg, autoPatchelfHook, wrapGAppsHook
-, runtimeShell, gsettings-desktop-schemas }:
+{
+  lib,
+  pkgs,
+  stdenv
+}:
 
 let
-  versionSuffix = "20220216215910.c82d65a685";
+  package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
+  mkKeybaseGui = pkgs.callPackage package {};
 in
 
-stdenv.mkDerivation rec {
+mkKeybaseGui {
   pname = "keybase-gui";
-  version = "5.9.3"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
-
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
-    hash = "sha256-JY2DaqApv6K02y3B+JIXpV4SvvMQpBhw9eqr/5Sn0cg=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gsettings-desktop-schemas
-    gtk3
-    libappindicator-gtk3
-    libnotify
-    nspr
-    nss
-    pango
-    systemd
-    xorg.libX11
-    xorg.libXScrnSaver
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrandr
-    xorg.libXrender
-    xorg.libXtst
-    xorg.libxcb
-    libdrm
-    mesa.out
-  ];
-
-  runtimeDependencies = [
-    (lib.getLib udev)
-    libappindicator-gtk3
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-  dontPatchELF = true;
-
-  unpackPhase = ''
-    ar xf $src
-    tar xf data.tar.xz
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv usr/share $out/share
-    mv opt/keybase $out/share/
-
-    cat > $out/bin/keybase-gui <<EOF
-    #!${runtimeShell}
-
-    checkFailed() {
-      if [ "\$NIX_SKIP_KEYBASE_CHECKS" = "1" ]; then
-        return
-      fi
-      echo "Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check." >&2
-      exit 1
-    }
-
-    if [ ! -S "\$XDG_RUNTIME_DIR/keybase/keybased.sock" ]; then
-      echo "Keybase service doesn't seem to be running." >&2
-      echo "You might need to run: keybase service" >&2
-      checkFailed
-    fi
-
-    if [ -z "\$(keybase status | grep kbfsfuse)" ]; then
-      echo "Could not find kbfsfuse client in keybase status." >&2
-      echo "You might need to run: kbfsfuse" >&2
-      checkFailed
-    fi
-
-    exec $out/share/keybase/Keybase "\$@"
-    EOF
-    chmod +x $out/bin/keybase-gui
-
-    substituteInPlace $out/share/applications/keybase.desktop \
-      --replace run_keybase $out/bin/keybase-gui
-  '';
-
-  meta = with lib; {
+  meta = {
     homepage = "https://www.keybase.io/";
     description = "The Keybase official GUI";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ avaq rvolosatovs puffnfresh np Br1ght0ne shofius ];
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/tools/security/keybase/linux.nix b/pkgs/tools/security/keybase/linux.nix
new file mode 100644
index 000000000000..4d52cc8c2636
--- /dev/null
+++ b/pkgs/tools/security/keybase/linux.nix
@@ -0,0 +1,121 @@
+{ stdenv, lib, fetchurl, alsa-lib, atk, cairo, cups, udev, libdrm, mesa
+, dbus, expat, fontconfig, freetype, gdk-pixbuf, glib, gtk3, libappindicator-gtk3
+, libnotify, nspr, nss, pango, systemd, xorg, autoPatchelfHook, wrapGAppsHook
+, runtimeShell, gsettings-desktop-schemas }:
+
+args@{
+  meta,
+  pname
+}:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  inherit pname;
+
+  # Check these places for new versions:
+  # https://prerelease.keybase.io/index.html
+  # https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
+  version = "5.9.3";
+  versionSuffix = "20220216215910.c82d65a685";
+
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version}-${versionSuffix}_amd64.deb";
+    sha256 = "sha256-JY2DaqApv6K02y3B+JIXpV4SvvMQpBhw9eqr/5Sn0cg=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libappindicator-gtk3
+    libnotify
+    nspr
+    nss
+    pango
+    systemd
+    xorg.libX11
+    xorg.libXScrnSaver
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libxcb
+    libdrm
+    mesa.out
+  ];
+
+  runtimeDependencies = [
+    (lib.getLib udev)
+    libappindicator-gtk3
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontPatchELF = true;
+
+  unpackPhase = ''
+    ar xf $src
+    tar xf data.tar.xz
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv usr/share $out/share
+    mv opt/keybase $out/share/
+
+    cat > $out/bin/keybase-gui <<EOF
+    #!${runtimeShell}
+
+    checkFailed() {
+      if [ "\$NIX_SKIP_KEYBASE_CHECKS" = "1" ]; then
+        return
+      fi
+      echo "Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check." >&2
+      exit 1
+    }
+
+    if [ ! -S "\$XDG_RUNTIME_DIR/keybase/keybased.sock" ]; then
+      echo "Keybase service doesn't seem to be running." >&2
+      echo "You might need to run: keybase service" >&2
+      checkFailed
+    fi
+
+    if [ -z "\$(keybase status | grep kbfsfuse)" ]; then
+      echo "Could not find kbfsfuse client in keybase status." >&2
+      echo "You might need to run: kbfsfuse" >&2
+      checkFailed
+    fi
+
+    exec $out/share/keybase/Keybase "\$@"
+    EOF
+    chmod +x $out/bin/keybase-gui
+
+    substituteInPlace $out/share/applications/keybase.desktop \
+      --replace run_keybase $out/bin/keybase-gui
+  '';
+
+  meta = args.meta // {
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ avaq rvolosatovs puffnfresh np Br1ght0ne shofius ];
+  };
+}
