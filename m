From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sat, 15 Jul 2023 18:05:53 +0000
Message-ID: <243298.c1636845832@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1636845832
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the link! Do you have any idea what can be done with the current compilation issue? It's availalbe [here](https://logs.ofborg.org/?key=nixos/nixpkgs.243298&attempt_id=dd7df179-46f8-4856-b9a7-dcd33c46fa4c).

portmidi doesn’t propagate its build inputs, so you don’t have to rebuild it. It also appears I was wrong about the stdenv. I thought Qt would provide an 11.0 SDK one, but it’s apparently still the default 10.12 SDK stdenv. Using the 11.0 SDK stdenv directly allows it to build for me. I apologize for not doing more testing (aside from confirming the expression for portaudio). Here’s a diff with the changes I made to get it to build for x86_64-darwin.

```diff
diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 07a9e36a0ab..da0c8110a66 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -31,10 +31,11 @@
 }:
 
 let
+  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   # portaudio and portmidi propagate Darwin frameworks. Rebuild them using the
   # 11.0 stdenv from Qt and the 11.0 SDK frameworks.
   portaudio' = if stdenv.isDarwin then portaudio.override {
-      inherit stdenv;
+      stdenv = stdenv';
       inherit (darwin.apple_sdk_11_0.frameworks)
         AudioUnit
         AudioToolbox
@@ -43,17 +44,7 @@ let
         Carbon
       ;
     } else portaudio;
-  portmidi' = if stdenv.isDarwin then portmidi.override {
-      inherit stdenv;
-      inherit (darwin.apple_sdk_11_0.frameworks)
-        Carbon
-        CoreAudio
-        CoreFoundation
-        CoreMIDI
-        CoreServices
-      ;
-    } else portmidi;
-in stdenv.mkDerivation rec {
+in stdenv'.mkDerivation rec {
   pname = "musescore";
   version = "4.1.0";
 
@@ -101,7 +92,7 @@ in stdenv.mkDerivation rec {
     libsndfile
     libvorbis
     portaudio'
-    portmidi'
+    portmidi
     flac
     qtbase
     qtdeclarative
```

Unfortunately, it fails during install phase. At least it’s not SDK related ….

```console
CMake Error at src/app/cmake_install.cmake:87 (file):
  file INSTALL cannot find
  "/private/tmp/nix-build-qtbase-5.15.9.drv-0/qtbase-a196623/$(out)/$(qtQmlPrefix)":
  No such file or directory.
Call Stack (most recent call first):
  src/cmake_install.cmake:42 (include)
  cmake_install.cmake:57 (include)


FAILED: CMakeFiles/install.util
cd /tmp/nix-build-musescore-4.1.0.drv-0/source/build && /nix/store/q6cc8rhv9v8ji23xw3d8rp2ns0cclzc1-cmake-3.26.4/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.
```
