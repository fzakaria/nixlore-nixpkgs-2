From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: signal-desktop on darwin
Date: Sat, 08 May 2021 22:25:19 +0000
Message-ID: <122256.patch.46c509f58898@nixpkgs.nixlore.dev>
In-Reply-To: <122256@nixpkgs.nixlore.dev>
References: <122256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122256/commits/46c509f588981f1b6c00aa83866d16c20b6b9b15
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signal-desktop/default.nix                | 212 +++++++++++-------
 1 file changed, 126 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index d4a72e657cd3..6746b5d8104e 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -10,9 +10,14 @@
 , hunspellDicts, spellcheckerLanguage ? null # E.g. "de_DE"
 # For a full list of available languages:
 # $ cat pkgs/development/libraries/hunspell/dictionaries.nix | grep "dictFileName =" | awk '{ print $3 }'
+, undmg
 }:
 
 let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+  pname = "signal-desktop";
+
   customLanguageWrapperArgs = (with lib;
     let
       # E.g. "de_DE" -> "de-de" (spellcheckerLanguage -> hunspellDict)
@@ -22,81 +27,112 @@ let
       then ''
         --set HUNSPELL_DICTIONARIES "${hunspellDicts.${hunspellDict}}/share/hunspell" \
         --set LC_MESSAGES "${spellcheckerLanguage}"''
-      else "");
-in stdenv.mkDerivation rec {
-  pname = "signal-desktop";
-  version = "5.0.0"; # Please backport all updates to the stable channel.
-  # All releases have a limited lifetime and "expire" 90 days after the release.
-  # When releases "expire" the application becomes unusable until an update is
-  # applied. The expiration date for the current release can be extracted with:
-  # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/Signal/resources/app.asar"
-  # (Alternatively we could try to patch the asar archive, but that requires a
-  # few additional steps and might not be the best idea.)
-
-  src = fetchurl {
-    url = "https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_${version}_amd64.deb";
-    sha256 = "17hxg61m9kk1kph6ifqy6507kzx5hi6yafr2mj8n0a6c39vc8f9g";
+       else "");
+
+  x86_64-darwin-version = "5.0.0";
+  x86_64-darwin-sha256 = "09ag5mmpx7vqz5dg2fd89sgj6y89q4kin7rnn5zjsbyig6m6xp0y";
+
+  x86_64-linux-version = "5.0.0";
+  x86_64-linux-sha256 = "17hxg61m9kk1kph6ifqy6507kzx5hi6yafr2mj8n0a6c39vc8f9g";
+
+  version = {
+    x86_64-darwin = x86_64-darwin-version;
+    x86_64-linux = x86_64-linux-version;
+  }.${system} or throwSystem;
+
+  src = {
+    x86_64-darwin = fetchurl {
+      url = "https://updates.signal.org/desktop/signal-desktop-mac-${version}.dmg";
+      sha256 = x86_64-darwin-sha256;
+    };
+    x86_64-linux = fetchurl {
+      url = "https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_${version}_amd64.deb";
+      sha256 = x86_64-linux-sha256;
+    };
+  }.${system} or throwSystem;
+
+  meta = {
+    description = "Private, simple, and secure messenger";
+    longDescription = ''
+      Signal Desktop is an Electron application that links with your
+      "Signal Android" or "Signal iOS" app.
+    '';
+    homepage    = "https://signal.org/";
+    changelog   = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";
+    license     = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ixmatus primeos equirosa ];
+    platforms   = [ "x86_64-linux" "x86_64-darwin" ];
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    alsaLib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gnome2.GConf
-    gtk3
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
-    libappindicator-gtk3
-    libnotify
-    libuuid
-    mesa # for libgbm
-    nspr
-    nss
-    pango
-    systemd
-    xorg.libxcb
-  ];
-
-  runtimeDependencies = [
-    (lib.getLib systemd)
-    libnotify
-    libdbusmenu
-  ];
-
-  unpackPhase = "dpkg-deb -x $src .";
-
-  dontBuild = true;
-  dontConfigure = true;
-  dontPatchELF = true;
-  # We need to run autoPatchelf manually with the "no-recurse" option, see
-  # https://github.com/NixOS/nixpkgs/pull/78413 for the reasons.
-  dontAutoPatchelf = true;
-
-  installPhase = ''
+  linux = stdenv.mkDerivation rec {
+    inherit version src meta pname;
+    # Please backport all updates to the stable channel.
+    # All releases have a limited lifetime and "expire" 90 days after the release.
+    # When releases "expire" the application becomes unusable until an update is
+    # applied. The expiration date for the current release can be extracted with:
+    # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/Signal/resources/app.asar"
+    # (Alternatively we could try to patch the asar archive, but that requires a
+    # few additional steps and might not be the best idea.)
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      dpkg
+      wrapGAppsHook
+    ];
+
+    buildInputs = [
+      alsaLib
+      at-spi2-atk
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gnome2.GConf
+      gtk3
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
+      libappindicator-gtk3
+      libnotify
+      libuuid
+      mesa # for libgbm
+      nspr
+      nss
+      pango
+      systemd
+      xorg.libxcb
+    ];
+
+    runtimeDependencies = [
+      (lib.getLib systemd)
+      libnotify
+      libdbusmenu
+    ];
+
+    unpackPhase = "dpkg-deb -x $src .";
+
+    dontBuild = true;
+    dontConfigure = true;
+    dontPatchELF = true;
+    # We need to run autoPatchelf manually with the "no-recurse" option, see
+    # https://github.com/NixOS/nixpkgs/pull/78413 for the reasons.
+    dontAutoPatchelf = true;
+
+    installPhase = ''
     runHook preInstall
 
     mkdir -p $out/lib
@@ -130,19 +166,23 @@ in stdenv.mkDerivation rec {
     patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/Signal/resources/app.asar.unpacked/node_modules/ringrtc/build/linux/libringrtc.node
   '';
 
-  # Tests if the application launches and waits for "Link your phone to Signal Desktop":
-  passthru.tests.application-launch = nixosTests.signal-desktop;
+    # Tests if the application launches and waits for "Link your phone to Signal Desktop":
+    passthru.tests.application-launch = nixosTests.signal-desktop;
+  };
 
-  meta = {
-    description = "Private, simple, and secure messenger";
-    longDescription = ''
-      Signal Desktop is an Electron application that links with your
-      "Signal Android" or "Signal iOS" app.
+  darwin = stdenv.mkDerivation {
+    inherit pname version src meta;
+
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = "Signal.app";
+
+    installPhase = ''
+      mkdir -p $out/Applications/Signal.app
+      cp -R . $out/Applications/Signal.app
     '';
-    homepage    = "https://signal.org/";
-    changelog   = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";
-    license     = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ ixmatus primeos equirosa ];
-    platforms   = [ "x86_64-linux" ];
   };
-}
+
+in if stdenv.isDarwin
+  then darwin
+  else linux
