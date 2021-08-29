From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 23:26:15 +0000
Message-ID: <136095.c907897042@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-907897042
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Diff for fixing Darwin support
```diff
diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
index cbf1637fa70..12949c4d226 100644
--- a/pkgs/applications/editors/lite-xl/default.nix
+++ b/pkgs/applications/editors/lite-xl/default.nix
@@ -11,6 +11,7 @@
 , freetype
 , agg
 , reproc
+, Foundation
 }:
 
 stdenv.mkDerivation rec {
@@ -43,7 +44,16 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ meson pkg-config ninja ];
 
-  buildInputs = [ lua5_2 pcre2 SDL2 freetype agg reproc ];
+  buildInputs = [
+    lua5_2
+    pcre2
+    SDL2
+    freetype
+    agg
+    reproc
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Foundation
+  ];
 
   meta = with lib; {
     description = "A lightweight text editor written in Lua";
diff --git a/pkgs/development/libraries/agg/default.nix b/pkgs/development/libraries/agg/default.nix
index 39e27c909b5..ca290f5de7c 100644
--- a/pkgs/development/libraries/agg/default.nix
+++ b/pkgs/development/libraries/agg/default.nix
@@ -9,7 +9,15 @@ stdenv.mkDerivation rec {
     sha256 = "07wii4i824vy9qsvjsgqxppgqmfdxq0xa87i5yk53fijriadq7mb";
   };
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ autoconf automake libtool freetype SDL libX11 ];
+  buildInputs = [
+    autoconf
+    automake
+    libtool
+    freetype
+    SDL
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libX11
+  ];
 
   postPatch = ''
     substituteInPlace include/agg_renderer_outline_aa.h \
@@ -22,7 +30,13 @@ stdenv.mkDerivation rec {
     sh autogen.sh
   '';
 
-  configureFlags = [ "--x-includes=${libX11.dev}/include" "--x-libraries=${libX11.out}/lib" "--enable-examples=no" ];
+  configureFlags = [
+    (lib.strings.enableFeature stdenv.hostPlatform.isLinux "platform")
+    "--enable-examples=no"
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--x-includes=${libX11.dev}/include"
+    "--x-libraries=${libX11.out}/lib"
+  ];
 
   # libtool --tag=CXX --mode=link g++ -g -O2 libexamples.la ../src/platform/X11/libaggplatformX11.la ../src/libagg.la -o alpha_mask2 alpha_mask2.o
   # libtool: error: cannot find the library 'libexamples.la'
@@ -43,6 +57,6 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.gpl2Plus;
     homepage = "http://www.antigrain.com/";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b45eff217c4..19c166c1d25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3029,7 +3029,9 @@ with pkgs;
 
   lite = callPackage ../applications/editors/lite { };
 
-  lite-xl = callPackage ../applications/editors/lite-xl { };
+  lite-xl = callPackage ../applications/editors/lite-xl {
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  };
 
   loadwatch = callPackage ../tools/system/loadwatch { };
 
```
![Screenshot_macOS_2021-08-30_01:13:21](https://user-images.githubusercontent.com/23431373/131268694-f1a2705b-57b5-4d2f-abfa-b833945a6c84.png)
