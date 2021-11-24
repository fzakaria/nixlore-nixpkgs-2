From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: Add darwin support
Date: Wed, 24 Nov 2021 06:24:57 +0000
Message-ID: <147229.patch.945fb5bae4fd@nixpkgs.nixlore.dev>
In-Reply-To: <147229@nixpkgs.nixlore.dev>
References: <147229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147229/commits/945fb5bae4fdd55e814fa9374c1e87134060327a
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/marktext/default.nix | 106 +++++++++++++-------
 1 file changed, 69 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
index 1e71493e5fec..1ec95e801aec 100644
--- a/pkgs/applications/misc/marktext/default.nix
+++ b/pkgs/applications/misc/marktext/default.nix
@@ -1,54 +1,86 @@
-{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3 }:
+{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3, stdenv, undmg }:
 
 let
   pname = "marktext";
   version = "v0.16.3";
   name = "${pname}-${version}-binary";
 
-  src = fetchurl {
-    url = "https://github.com/marktext/marktext/releases/download/${version}/marktext-x86_64.AppImage";
-    sha256 = "0s93c79vy2vsi7b6xq4hvsvjjad8bdkhl1q135vp98zmbf7bvm9b";
-  };
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/marktext/marktext/releases/download/${version}/marktext-x86_64.AppImage";
+      sha256 = "0s93c79vy2vsi7b6xq4hvsvjjad8bdkhl1q135vp98zmbf7bvm9b";
+    };
+
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/marktext/marktext/releases/download/${version}/marktext.dmg";
+      sha256 = "sha256-cFTlakOdXQndSwiY4B5UHhr7Ivx0VWZ4vLAG03weBB0=";
+    };
 
-  appimageContents = appimageTools.extractType2 {
-    inherit name src;
+    aarch64-darwin = srcs.x86_64-darwin;
   };
-in
-appimageTools.wrapType2 rec {
-  inherit name src;
-
-  profile = ''
-    export LC_ALL=C.UTF-8
-  ''
-  # Fixes file open dialog error
-  #     GLib-GIO-ERROR **: 20:36:48.243: No GSettings schemas are installed on the system
-  # See https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-608034097
-  + ''
-    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
-  '';
-
-  multiPkgs = null; # no 32bit needed
-  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [
-    p.libsecret
-    p.xorg.libxkbfile
-  ];
-
-  extraInstallCommands = ''
+
+  src = srcs.${stdenv.hostPlatform.system} or throwSystem;
+
+  linux = appimageTools.wrapType2 rec {
+    inherit name src meta;
+
+    appimageContents = appimageTools.extractType2 {
+      inherit name src;
+    };
+
+    profile = ''
+      export LC_ALL=C.UTF-8
+    ''
+    # Fixes file open dialog error
+    #     GLib-GIO-ERROR **: 20:36:48.243: No GSettings schemas are installed on the system
+    # See https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-608034097
+    + ''
+      export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+    '';
+
+    multiPkgs = null; # no 32bit needed
+    extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [
+      p.libsecret
+      p.xorg.libxkbfile
+    ];
+
     # Strip version from binary name.
-    mv $out/bin/${name} $out/bin/${pname}
+    extraInstallCommands = ''
+      # Strip version from binary name.
+      mv $out/bin/${name} $out/bin/${pname}
+
+      install -m 444 -D ${appimageContents}/marktext.desktop $out/share/applications/marktext.desktop
+      substituteInPlace $out/share/applications/marktext.desktop \
+        --replace "Exec=AppRun" "Exec=${pname} --"
+
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+
+  };
 
-    install -m 444 -D ${appimageContents}/marktext.desktop $out/share/applications/marktext.desktop
-    substituteInPlace $out/share/applications/marktext.desktop \
-      --replace "Exec=AppRun" "Exec=${pname} --"
+  darwin = stdenv.mkDerivation {
+    inherit pname src meta version;
 
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = "Mark Text.app";
+
+    installPhase = ''
+      mkdir -p "$out/Applications/Mark Text.app"
+      cp -R . "$out/Applications/Mark Text.app"
+    '';
+  };
 
   meta = with lib; {
     description = "A simple and elegant markdown editor, available for Linux, macOS and Windows";
     homepage = "https://marktext.app";
     license = licenses.mit;
-    maintainers = with maintainers; [ nh2 ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ nh2 arkivm ];
+    platforms = builtins.attrNames srcs;
   };
-}
+in
+if stdenv.isDarwin
+then darwin
+else linux
