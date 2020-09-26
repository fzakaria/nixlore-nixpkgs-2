From: =?utf-8?q?Patryk_Nied=C5=BAwiedzi=C5=84ski?= <pniedzwiedzinski19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add brave for darwin
Date: Sat, 26 Sep 2020 12:00:18 +0000
Message-ID: <98853.patch.378da6861965@nixpkgs.nixlore.dev>
In-Reply-To: <98853@nixpkgs.nixlore.dev>
References: <98853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98853/commits/378da6861965dfbda2d78cb9b6cb0ff9849da584
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/brave/default.nix     | 220 ++++++++++--------
 1 file changed, 125 insertions(+), 95 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index ceceffb8da08..d16d931e4781 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -39,123 +39,153 @@
 , zlib
 , xdg_utils
 , wrapGAppsHook
+, undmg
 }:
 
 let
 
-rpath = lib.makeLibraryPath [
-  alsaLib
-  at-spi2-atk
-  at-spi2-core
-  atk
-  cairo
-  cups
-  dbus
-  expat
-  fontconfig
-  freetype
-  gdk-pixbuf
-  glib
-  gnome2.GConf
-  gtk3
-  libdrm
-  libpulseaudio
-  libX11
-  libXScrnSaver
-  libXcomposite
-  libXcursor
-  libXdamage
-  libXext
-  libXfixes
-  libXi
-  libXrandr
-  libXrender
-  libXtst
-  libuuid
-  mesa
-  nspr
-  nss
-  pango
-  udev
-  xdg_utils
-  xorg.libxcb
-  zlib
-];
-
-in
-
-stdenv.mkDerivation rec {
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
   pname = "brave";
   version = "1.12.112";
 
-  src = fetchurl {
-    url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    sha256 = "0nvxmz1wrr6cfyhbnrfjsy9szbjmvjl6080pgkp25xa8rcql5gmb";
+  src = let
+    base = "https://github.com/brave/brave-browser/releases/download/v${version}";
+  in {
+    x86_64-darwin = fetchurl {
+      url = "${base}/Brave-Browser.dmg";
+      sha256 = "09k6rdr14ihfxfz3lw6a9xmr98dkxamcrrnayixzcdqpwhqw7y1j";
+    };
+    x86_64-linux = fetchurl {
+      url = "${base}/brave-browser_${version}_amd64.deb";
+      sha256 = "0nvxmz1wrr6cfyhbnrfjsy9szbjmvjl6080pgkp25xa8rcql5gmb";
+    };
+  }.${system} or throwSystem;
+
+
+  rpath = lib.makeLibraryPath [
+    alsaLib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gnome2.GConf
+    gtk3
+    libdrm
+    libpulseaudio
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libuuid
+    mesa
+    nspr
+    nss
+    pango
+    udev
+    xdg_utils
+    xorg.libxcb
+    zlib
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://brave.com/";
+    description = "Privacy-oriented browser for Desktop and Laptop computers";
+    changelog = "https://github.com/brave/brave-browser/blob/v${version}/CHANGELOG.md";
+    longDescription = ''
+      Brave browser blocks the ads and trackers that slow you down,
+      chew up your bandwidth, and invade your privacy. Brave lets you
+      contribute to your favorite creators automatically.
+    '';
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ uskudnik rht jefflabonte ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
 
-  dontConfigure = true;
-  dontBuild = true;
-  dontPatchELF = true;
+  linux = stdenv.mkDerivation rec {
+    inherit pname version src meta;
 
-  nativeBuildInputs = [ dpkg wrapGAppsHook ];
+    dontConfigure = true;
+    dontBuild = true;
+    dontPatchELF = true;
 
-  buildInputs = [ glib gsettings-desktop-schemas gnome3.adwaita-icon-theme ];
+    nativeBuildInputs = [ dpkg wrapGAppsHook ];
 
-  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
+    buildInputs = [ glib gsettings-desktop-schemas gnome3.adwaita-icon-theme ];
 
-  installPhase = ''
-      mkdir -p $out $out/bin
+    unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
 
-      cp -R usr/share $out
-      cp -R opt/ $out/opt
+    installPhase = ''
+        mkdir -p $out $out/bin
 
-      export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
+        cp -R usr/share $out
+        cp -R opt/ $out/opt
 
-      # Fix path to bash in $BINARYWRAPPER
-      substituteInPlace $BINARYWRAPPER \
-          --replace /bin/bash ${stdenv.shell}
+        export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
 
-      ln -sf $BINARYWRAPPER $out/bin/brave
+        # Fix path to bash in $BINARYWRAPPER
+        substituteInPlace $BINARYWRAPPER \
+            --replace /bin/bash ${stdenv.shell}
 
-      patchelf \
-          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          --set-rpath "${rpath}" $out/opt/brave.com/brave/brave
+        ln -sf $BINARYWRAPPER $out/bin/brave
 
-      # Fix paths
-      substituteInPlace $out/share/applications/brave-browser.desktop \
-          --replace /usr/bin/brave-browser-stable $out/bin/brave
-      substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
-          --replace /opt/brave.com $out/opt/brave.com
-      substituteInPlace $out/share/menu/brave-browser.menu \
-          --replace /opt/brave.com $out/opt/brave.com
-      substituteInPlace $out/opt/brave.com/brave/default-app-block \
-          --replace /opt/brave.com $out/opt/brave.com
+        patchelf \
+            --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+            --set-rpath "${rpath}" $out/opt/brave.com/brave/brave
 
-      # Correct icons location
-      icon_sizes=("16" "22" "24" "32" "48" "64" "128" "256")
+        # Fix paths
+        substituteInPlace $out/share/applications/brave-browser.desktop \
+            --replace /usr/bin/brave-browser-stable $out/bin/brave
+        substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
+            --replace /opt/brave.com $out/opt/brave.com
+        substituteInPlace $out/share/menu/brave-browser.menu \
+            --replace /opt/brave.com $out/opt/brave.com
+        substituteInPlace $out/opt/brave.com/brave/default-app-block \
+            --replace /opt/brave.com $out/opt/brave.com
 
-      for icon in ''${icon_sizes[*]}
-      do
-          mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
-          ln -s $out/opt/brave.com/brave/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-browser.png
-      done
+        # Correct icons location
+        icon_sizes=("16" "22" "24" "32" "48" "64" "128" "256")
 
-      # Replace xdg-settings and xdg-mime
-      ln -sf ${xdg_utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
-      ln -sf ${xdg_utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
-  '';
+        for icon in ''${icon_sizes[*]}
+        do
+            mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
+            ln -s $out/opt/brave.com/brave/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-browser.png
+        done
 
-  meta = with stdenv.lib; {
-    homepage = "https://brave.com/";
-    description = "Privacy-oriented browser for Desktop and Laptop computers";
-    changelog = "https://github.com/brave/brave-browser/blob/v${version}/CHANGELOG.md";
-    longDescription = ''
-      Brave browser blocks the ads and trackers that slow you down,
-      chew up your bandwidth, and invade your privacy. Brave lets you
-      contribute to your favorite creators automatically.
+        # Replace xdg-settings and xdg-mime
+        ln -sf ${xdg_utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
+        ln -sf ${xdg_utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
     '';
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ uskudnik rht jefflabonte ];
-    platforms = [ "x86_64-linux" ];
   };
-}
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version src meta;
+
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = "Brave Browser.app";
+
+    installPhase = ''
+      mkdir -p $out/Applications/Brave-Browser.app
+      cp -R . $out/Applications/Brave-Browser.app
+    '';
+  };
+
+in if stdenv.isDarwin
+  then darwin
+  else linux
