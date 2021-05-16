From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] arcan: init at 0.6.1pre1+unstable=2021-07-08
Date: Sun, 16 May 2021 20:29:45 +0000
Message-ID: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287/commits/5173689a886d9c2b18e5ba87393c58265ba27f32
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arcan/default.nix | 164 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 +
 2 files changed, 166 insertions(+)
 create mode 100644 pkgs/development/libraries/arcan/default.nix

diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
new file mode 100644
index 000000000000..9ddaddd48904
--- /dev/null
+++ b/pkgs/development/libraries/arcan/default.nix
@@ -0,0 +1,164 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, xz
+, libuvc
+, libffi
+, libX11
+, libxcb
+, libXcomposite
+, libXfixes
+, xcbutil
+, xcbutilwm
+, libXau
+, libXdmcp
+, openal
+, freetype
+, sqlite
+, libGL
+, libdrm
+, libxkbcommon
+, mesa
+, valgrind
+, luajit
+, libusb1
+, harfbuzzFull
+, SDL2
+, withVLC ? true
+, libvlc
+, withFFmpeg ? true
+, ffmpeg-full
+, withWayland ? true
+, wayland
+, wayland-protocols
+, withEspeak ? true
+, espeak-classic
+, withLibmagic ? true
+, file
+, withTesseract ? true
+, tesseract
+, withLeptonica ? true
+, leptonica
+, withVNC ? true
+, libvncserver
+, debugging ? false
+}:
+
+let
+  srcs = {
+    arcan = fetchFromGitHub {
+      owner = "letoram";
+      repo = "arcan";
+      rev = "f3341ab94b32d02f3d15c3b91a512b2614e950a5";
+      sha256 = "sha256-YBtRA5uCk4tjX3Bsu5vMkaNaCLRlM6HVQ53sna3gDsY=";
+    };
+
+    openal = fetchFromGitHub {
+      owner = "letoram";
+      repo = "openal";
+      rev = "1c7302c580964fee9ee9e1d89ff56d24f934bdef";
+      sha256 = "sha256-InqU59J0zvwJ20a7KU54xTM7d76VoOlFbtj7KbFlnTU=";
+    };
+  };
+in stdenv.mkDerivation rec {
+  pname = "arcan";
+  version = "0.6.1pre1+unstable=2021-07-08";
+
+  src = srcs.arcan;
+
+  postUnpack = ''
+    mkdir --parents $sourceRoot/external/git/openal
+    pushd $sourceRoot/external/git/
+    cp --recursive ${srcs.openal}/* openal/
+    chmod --recursive 777 openal/
+    popd
+  '';
+
+  postPatch = ''
+    substituteInPlace ./src/platform/posix/paths.c \
+      --replace "/usr/bin" "$out/bin" \
+      --replace "/usr/share" "$out/share"
+
+    substituteInPlace ./src/CMakeLists.txt \
+      --replace "SETUID" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openal
+    freetype
+    sqlite
+    libuvc
+    libGL
+    SDL2
+    libdrm
+    libxkbcommon
+    mesa
+    valgrind
+    luajit
+    libusb1
+    libvlc
+    xz
+    libffi
+    libX11
+    libxcb
+    libXcomposite
+    libXfixes
+    xcbutil
+    xcbutilwm
+    libXau
+    libXdmcp
+    harfbuzzFull
+  ] ++ lib.optionals withFFmpeg [
+    ffmpeg-full
+  ] ++ lib.optionals withWayland [
+    wayland
+    wayland-protocols
+  ] ++ lib.optionals withEspeak [
+    espeak-classic
+  ] ++ lib.optionals withLibmagic [
+    file
+  ] ++ lib.optionals withTesseract [
+    tesseract
+  ] ++ lib.optionals withLeptonica [
+    leptonica
+  ] ++ lib.optionals withVNC [
+    libvncserver
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_PRESET=everything"
+    "-DISTR_TAG=Nixpkgs"
+    "-DENGINE_BUILDTAG=${version}+Nixpkgs"
+    "../src"
+  ] ++ lib.optionals debugging [
+    "-DCMAKE_BUILD_TYPE=Debug"
+  ];
+
+  hardeningDisable = [
+    "format"
+  ] ++ lib.optionals debugging [
+    "fortify"
+  ];
+
+  meta = with lib; {
+    description = "Scriptable Multimedia Engine";
+    longDescription = ''
+      Arcan  is a portable and fast self-sufficient multimedia engine for
+      advanced visualization and analysis work in a wide range of applications
+      e.g. game development, real-time streaming video,  monitoring  and
+      surveillance, up to and including desktop compositors and window managers.
+    '';
+    homepage = "https://github.com/letoram/arcan";
+    changelog = "https://github.com/letoram/arcan/releases/tag/${version}";
+    license = with licenses; [ gpl2Plus lgpl2Plus bsd3 ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ a12l ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b94ddc7793a..4fcb7cae0b19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -184,6 +184,8 @@ in
 
   antsimulator = callPackage ../games/antsimulator { };
 
+  arcan = callPackage ../development/libraries/arcan { };
+
   atuin = callPackage ../tools/misc/atuin {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
