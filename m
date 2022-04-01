From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Fri, 01 Apr 2022 06:33:01 +0000
Message-ID: <166428.c1085488370@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#issuecomment-1085488370
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey and thanks for the patch. The diff is too big IMO, and it can be reduced to much less with something along the lines of:
```diff
diff --git i/pkgs/applications/networking/instant-messengers/zoom-us/default.nix w/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 4aa9dbc9b10..078895cf43e 100644
--- i/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ w/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -34,6 +34,10 @@ let
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
       sha256 = "0rynpw2fjn9j75f34rk0rgqn9wzyzgzmwh1a3xcx7hqingv45k53";
     };
+    x86_64-darwin = fetchurl {
+      url = "https://zoom.us/client/${version}/Zoom.pkg";
+      sha256 = "1p83691bid8kz5mw09x6l9zvjglfszi5vbhfmbbpiqhiqcxlfz83";
+    };
   };
 
   libs = lib.makeLibraryPath ([
@@ -71,21 +75,35 @@ stdenv.mkDerivation rec {
 
   src = srcs.${stdenv.hostPlatform.system};
 
-  dontUnpack = true;
+  unpackPhase = lib.optionalString stdenv.isDarwin ''
+    xar -xf $src
+    zcat < zoomus.pkg/Payload | cpio -i
+  '';
 
   nativeBuildInputs = [
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    xar
+    cpio
   ];
 
-  installPhase = ''
+  installPhase = { x86_64-linux = ''
     runHook preInstall
     mkdir $out
     tar -C $out -xf $src
     mv $out/usr/* $out/
     runHook postInstall
   '';
+  x86_64-darwin = ''
+    runHook preInstall
+    mkdir -p $out/Applications/zoom.us.app
+    cp -R . $out/Applications/zoom.us.app
+    runHook postInstall
+  '';
+  }.${stdenv.hostPlatform.system};
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.isLinux ''
     # Desktop File
     substituteInPlace $out/share/applications/Zoom.desktop \
         --replace "Exec=/usr/bin/zoom" "Exec=$out/bin/zoom"
```
