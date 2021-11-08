From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Mon, 08 Nov 2021 20:00:19 +0000
Message-ID: <142372.c963522709@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372#issuecomment-963522709
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not critical for this PR, I don't think, but I was able to compile with Breakpad after updating `gui/CMakeLists.txt`:

Here is what it looks like with the aforementioned `libsForQt5.qscintilla` reference in `top-level/all-packages.nix`:

`top-level/all-packages.nix`
```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a86c88a068b..e61c78ba332 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25836,6 +25836,7 @@ with pkgs;

   imgbrd-grabber = qt5.callPackage ../applications/graphics/imgbrd-grabber/default.nix {
     typescript = nodePackages.typescript;
+    qscintilla = libsForQt5.qscintilla;
   };

   imgcat = callPackage ../applications/graphics/imgcat { };
```
`default.nix`
```patch
diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
index e9a94d65d78..e583f43f0c2 100644
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ b/pkgs/applications/graphics/imgbrd-grabber/default.nix
@@ -18,6 +18,7 @@
 , openssl
 , rsync
 , typescript
+, breakpad
 }:

 stdenv.mkDerivation rec {
@@ -37,11 +38,11 @@ stdenv.mkDerivation rec {
     makeWrapper
     libpulseaudio
     typescript
+    breakpad
   ];

   nativeBuildInputs = [
-    # This causes a segfault for reasons unknown, leave it disabled for now
-    # qscintilla
+    qscintilla
     qtnetworkauth
     qtmultimedia
     qtbase
@@ -54,13 +55,20 @@ stdenv.mkDerivation rec {

   extraOutputsToLink = [ "doc" ];

-  patches = [ ./variableToString-instantiation.patch ];
+  patches = [
+    ./variableToString-instantiation.patch
+    ./threads.patch
+  ];

   postPatch = ''
     # the npm build step only runs typescript
     # run this step directly so it doesn't try and fail to download the unnecessary node_modules, etc.
     substituteInPlace ./sites/CMakeLists.txt --replace "npm install" "npm run build"

+    sed "s;\''${BREAKPAD}/src/client/linux;\${breakpad}/lib;" -i ./gui/CMakeLists.txt
+    sed "s;\''${BREAKPAD}/src;${breakpad}/include/breakpad;" -i ./gui/CMakeLists.txt
+    substituteInPlace ./gui/CMakeLists.txt --replace 'set(BREAKPAD "~/Programmation/google-breakpad")' 'set(BREAKPAD "${breakpad}")'
+
     # remove the vendored catch2
     rm -rf tests/src/vendor/catch
```
`threads.patch`
```patch
diff --git a/src/gui/CMakeLists.txt b/src/gui/CMakeLists.txt
index 03d1e797..bef25b9e 100644
--- a/gui/CMakeLists.txt
+++ b/gui/CMakeLists.txt
@@ -115,6 +115,7 @@ if(USE_BREAKPAD)
        endif()
    elseif(UNIX)
        set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fpermissive")
+       find_package(Threads REQUIRED)
        list(APPEND LIBS "${BREAKPAD}/src/client/linux/libbreakpad_client.a")
    endif()
    message(STATUS "Using Google Breakpad from ${BREAKPAD}")
@@ -129,7 +130,7 @@ else()
    add_executable(${PROJECT_NAME} ${SOURCES} ${FORMS} ${UTILS_SOURCES})
 endif()

-target_link_libraries(${PROJECT_NAME} ${QT_LIBRARIES} ${LIBS} lib)
+target_link_libraries(${PROJECT_NAME} ${QT_LIBRARIES} ${LIBS} lib Threads::Threads)

 if(ANDROID)
    # SSL
```
