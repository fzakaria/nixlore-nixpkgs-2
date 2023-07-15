From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sat, 15 Jul 2023 23:42:19 +0000
Message-ID: <243298.c1636917173@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1636917173
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it to build, but I ran into a few issues.

* It hardcodes x86_64 by default. I had to apply a fix in `postPatch`.
* The app bundle should be installed to `$out/Applications`.
* The wrapper args need tweaked to distinguish between Darwin and Linux.
* It was failing to open due to missing `QtQuick.Dialogs`. I had to add `qtquickcontrols` as a `buildInput`.
* It appears there is some third-party dep stuff installed to `$out/lib` and `$out/include`. Is that needed?

The following diff resolves these issues (except the last one). Testing was confirming it launched and that I could place notes on things in a document.

```diff
diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 56185fccf0d..4b344516c11 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -20,6 +20,7 @@
 , qtdeclarative
 , qtgraphicaleffects
 , flac
+, qtquickcontrols
 , qtquickcontrols2
 , qtscript
 , qtsvg
@@ -70,7 +71,8 @@ in stdenv'.mkDerivation rec {
 
   qtWrapperArgs = [
     # MuseScore JACK backend loads libjack at runtime.
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}"
+    "--prefix ${lib.optionalString stdenv.isDarwin "DY"}LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}"
+  ] ++ lib.optionals (!stdenv.isDarwin) [
     # There are some issues with using the wayland backend, see:
     # https://musescore.org/en/node/321936
     "--set-default QT_QPA_PLATFORM xcb"
@@ -100,6 +102,7 @@ in stdenv'.mkDerivation rec {
     qtbase
     qtdeclarative
     qtgraphicaleffects
+    qtquickcontrols
     qtquickcontrols2
     qtscript
     qtsvg
@@ -110,6 +113,16 @@ in stdenv'.mkDerivation rec {
     alsa-lib
   ];
 
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace build/cmake/SetupBuildEnvironment.cmake \
+      --replace 'set(CMAKE_OSX_ARCHITECTURES x86_64)' 'set(CMAKE_OSX_ARCHITECTURES ${stdenv.hostPlatform.darwinArch})'
+  '';
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir -p "$out/Applications"
+    mv "$out/mscore.app" "$out/Applications/mscore.app"
+  '';
+
   passthru.tests = nixosTests.musescore;
 
   meta = with lib; {
```
