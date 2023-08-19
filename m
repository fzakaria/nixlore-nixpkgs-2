From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: cleanup
Date: Sat, 19 Aug 2023 00:49:22 +0000
Message-ID: <249902.c1684615376@nixpkgs.nixlore.dev>
In-Reply-To: <249902@nixpkgs.nixlore.dev>
References: <249902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249902#issuecomment-1684615376
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch allows it to build and run, but it’s pretty broken. It just keeps resetting back to the main menu.

The platforms should probably also be `x86_64-darwin` and `x86_64-linux` (and maybe `i686-linux`). As far as I can tell, there’s no upstream support for aarch64 at all. I left it as-is for now.

I also moved the libraries from `nativeBuildInputs` to `buildInputs`.

```patch
diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
index b820a5f21869..079f848fe1a1 100644
--- a/pkgs/games/openarena/default.nix
+++ b/pkgs/games/openarena/default.nix
@@ -3,17 +3,19 @@
 , fetchFromGitHub
 , fetchzip
 , fetchpatch
-, curl
 , freetype
 , libglvnd
 , libogg
 , libvorbis
 , libxmp
-, makeBinaryWrapper
 , openal
-, pkg-config
 , SDL2
 , speex
+, Carbon
+, Cocoa
+, curl
+, pkg-config
+, makeBinaryWrapper
 , which
 , copyDesktopItems
 , autoPatchelfHook
@@ -55,18 +57,24 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [
-    curl
+  buildInputs = [
     freetype
     libglvnd
     libogg
     libvorbis
     libxmp
-    makeBinaryWrapper
     openal
-    pkg-config
     SDL2
     speex
+  ] ++ lib.optionals stdenv.isDarwin [
+    Carbon
+    Cocoa
+  ];
+
+  nativeBuildInputs = [
+    curl
+    makeBinaryWrapper
+    pkg-config
     which
   ] ++ lib.optionals stdenv.isLinux [
     copyDesktopItems
@@ -80,8 +88,17 @@ stdenv.mkDerivation (finalAttrs: {
     "USE_FREETYPE=1"
     "USE_OPENAL_DLOPEN=0"
     "USE_CURL_DLOPEN=0"
+    "ARCH=${stdenv.hostPlatform.linuxArch}"
   ];
 
+  preBuild = lib.optionalString stdenv.isDarwin ''
+    # Use openal and SDL2 from nixpkgs
+    substituteInPlace Makefile \
+      --replace '-framework OpenAL' -lopenal \
+      --replace 'LIBSDLMAIN=$(B)/libSDL2main.a' "" \
+      --replace '$(LIBSDIR)/macosx/libSDL2-2.0.0.dylib' '$(SDL_LIBS)'
+  '';
+
   installTargets = [ "copyfiles" ];
   installFlags = [ "COPYDIR=$(out)/share/openarena" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c77c662369e9..671779f9b9d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37896,7 +37896,9 @@ with pkgs;
 
   onscripter-en = callPackage ../games/onscripter-en { };
 
-  openarena = callPackage ../games/openarena { };
+  openarena = callPackage ../games/openarena {
+    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
+  };
 
   opendungeons = callPackage ../games/opendungeons { };
 
```
