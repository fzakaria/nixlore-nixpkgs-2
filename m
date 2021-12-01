From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passky-desktop: init at 5.0.0
Date: Wed, 01 Dec 2021 16:11:19 +0000
Message-ID: <148161.c983796569@nixpkgs.nixlore.dev>
In-Reply-To: <148161@nixpkgs.nixlore.dev>
References: <148161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148161#issuecomment-983796569
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add darwin support please:
```diff
diff --git i/pkgs/applications/misc/passky-desktop/default.nix w/pkgs/applications/misc/passky-desktop/default.nix
index edcd5ef5742..73abf202152 100644
--- i/pkgs/applications/misc/passky-desktop/default.nix
+++ w/pkgs/applications/misc/passky-desktop/default.nix
@@ -1,30 +1,22 @@
-{ lib, fetchurl, appimageTools }:
+{ lib, stdenv, fetchurl, appimageTools, undmg }:
 
 let
   pname = "passky-desktop";
   version = "5.0.0";
 
-  src = fetchurl {
-    url = "https://github.com/Rabbit-Company/Passky-Desktop/releases/download/v${version}/Passky-${version}.AppImage";
-    sha256 = "19sy9y2bcxrf10ifszinh4yn32q3032h3d1qxm046zffzl069807";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/Rabbit-Company/Passky-Desktop/releases/download/v${version}/Passky-${version}.AppImage";
+      sha256 = "19sy9y2bcxrf10ifszinh4yn32q3032h3d1qxm046zffzl069807";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/Rabbit-Company/Passky-Desktop/releases/download/v${version}/Passky-${version}.dmg";
+      sha256 = "sha256-lclJOaYe+2XeKhJb2WcOAzjBMzK3YEmlS4rXuRUJYU0=";
+    };
   };
+  src = srcs.${stdenv.hostPlatform.system};
 
   appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    mv $out/bin/${pname}-${version} $out/bin/${pname}
-
-    install -D ${appimageContents}/passky.desktop \
-      $out/share/applications/${pname}.desktop
-
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
 
   meta = with lib; {
     homepage = "https://passky.org";
@@ -32,6 +24,38 @@ appimageTools.wrapType2 {
     downloadPage = "https://github.com/Rabbit-Company/Passky-Desktop/releases";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ akkesm ];
-    platforms = [ "x86_64-linux" ];
+    platforms = builtins.attrNames srcs;
   };
-}
+
+  linux = appimageTools.wrapType2 {
+    inherit pname version src meta;
+
+    extraInstallCommands = ''
+      mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+      install -D ${appimageContents}/passky.desktop \
+        $out/share/applications/${pname}.desktop
+
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun' 'Exec=${pname}'
+
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+  };
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version src meta;
+
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      mkdir -p $out/Applications
+      cp -r *.app $out/Applications
+    '';
+  };
+in
+if stdenv.isDarwin
+then darwin
+else linux

```
