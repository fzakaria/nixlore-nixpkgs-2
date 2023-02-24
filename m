From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebastian.zaffarano@wolt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] insomnia: add support for aarch64-darwin
Date: Fri, 24 Feb 2023 11:48:25 +0000
Message-ID: <218007.patch.2a1ba2ee71f4@nixpkgs.nixlore.dev>
In-Reply-To: <218007@nixpkgs.nixlore.dev>
References: <218007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218007/commits/2a1ba2ee71f428132be85bf11c3078a3a582f397
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/insomnia/default.nix | 160 +++++++++++++---------
 1 file changed, 95 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index 8c6c2c73c2ca..1ba9c04a81af 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -3,7 +3,8 @@
 , at-spi2-atk, gsettings-desktop-schemas, gobject-introspection, wrapGAppsHook
 , libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
 , libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence, nghttp2
-, libudev0-shim, glibc, curl, openssl, autoPatchelfHook }:
+, libudev0-shim, glibc, curl, openssl, autoPatchelfHook ,undmg ,xar ,cpio
+}:
 
 let
   runtimeLibs = lib.makeLibraryPath [
@@ -13,84 +14,113 @@ let
     nghttp2
     openssl
   ];
-in stdenv.mkDerivation rec {
+
   pname = "insomnia";
   version = "2022.7.5";
+  nameApp = "Insomnia";
+
+  meta = with lib; {
+    homepage = "https://insomnia.rest/";
+    description = "The most intuitive cross-platform REST API Client";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ markus1189 babariviere ];
+  };
 
-  src = fetchurl {
+  src = if stdenv.hostPlatform.system == "x86_64-linux" then fetchurl {
     url =
       "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.deb";
     sha256 = "sha256-BJAiDv+Zg+wU6ovAkuMVTGN9WElOlC96m/GEYrg6exE=";
-  };
+  } else if stdenv.isDarwin then fetchurl {
+    url = 
+      "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
+    sha256 = "sha256-sAsSuCMFJL41GRGdXJgECPVKcCHkDM3lVHYiSqkM/K8=";
+  } else throw "Not supported on ${stdenv.hostPlatform.system}.";
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    makeWrapper
-    gobject-introspection
-    wrapGAppsHook
-  ];
+  linux = stdenv.mkDerivation rec {
+    inherit pname version src;
 
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    pango
-    gtk3
-    gsettings-desktop-schemas
-    libX11
-    libXScrnSaver
-    libXcomposite
-    libXcursor
-    libXdamage
-    libXext
-    libXfixes
-    libXi
-    libXrandr
-    libXrender
-    libXtst
-    libxcb
-    libxshmfence
-    mesa # for libgbm
-    nspr
-    nss
-  ];
+    nativeBuildInputs = [
+      autoPatchelfHook
+      dpkg
+      makeWrapper
+      gobject-introspection
+      wrapGAppsHook
+    ];
 
-  dontBuild = true;
-  dontConfigure = true;
-  dontWrapGApps = true;
+    buildInputs = [
+      alsa-lib
+      at-spi2-atk
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      pango
+      gtk3
+      gsettings-desktop-schemas
+      libX11
+      libXScrnSaver
+      libXcomposite
+      libXcursor
+      libXdamage
+      libXext
+      libXfixes
+      libXi
+      libXrandr
+      libXrender
+      libXtst
+      libxcb
+      libxshmfence
+      mesa # for libgbm
+      nspr
+      nss
+    ];
 
-  unpackPhase = "dpkg-deb -x $src .";
+    dontBuild = true;
+    dontConfigure = true;
+    dontWrapGApps = true;
 
-  installPhase = ''
-    mkdir -p $out/share/insomnia $out/lib $out/bin
+    unpackPhase = "dpkg-deb -x $src .";
 
-    mv usr/share/* $out/share/
-    mv opt/Insomnia/* $out/share/insomnia
+    installPhase = ''
+      mkdir -p $out/share/insomnia $out/lib $out/bin
 
-    ln -s $out/share/insomnia/insomnia $out/bin/insomnia
-    sed -i 's|\/opt\/Insomnia|'$out'/bin|g' $out/share/applications/insomnia.desktop
-  '';
+      mv usr/share/* $out/share/
+      mv opt/Insomnia/* $out/share/insomnia
 
-  preFixup = ''
-    wrapProgram "$out/bin/insomnia" --prefix LD_LIBRARY_PATH : ${runtimeLibs}
-  '';
+      ln -s $out/share/insomnia/insomnia $out/bin/insomnia
+      sed -i 's|\/opt\/Insomnia|'$out'/bin|g' $out/share/applications/insomnia.desktop
+    '';
 
-  meta = with lib; {
-    homepage = "https://insomnia.rest/";
-    description = "The most intuitive cross-platform REST API Client";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ markus1189 babariviere ];
+    preFixup = ''
+      wrapProgram "$out/bin/insomnia" --prefix LD_LIBRARY_PATH : ${runtimeLibs}
+    '';
+
+    meta = meta // { platforms = lib.platforms.darwin; };
   };
 
-}
+  darwin = stdenv.mkDerivation {
+    inherit pname version src;
+
+    # Archive extraction via undmg fails for this particular version.
+    nativeBuildInputs = [ makeWrapper undmg ];
+
+    sourceRoot = "${nameApp}.app";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/{Applications/${nameApp}.app,bin}
+      cp -R . $out/Applications/${nameApp}.app
+      makeWrapper $out/Applications/${nameApp}.app/Contents/MacOS/Insomnia $out/bin/${pname}
+      runHook postInstall
+    '';
+
+    meta = meta // { platforms = lib.platforms.darwin; };
+  };
+in
+if stdenv.isDarwin then darwin else linux
