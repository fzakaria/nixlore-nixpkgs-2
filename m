From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepassxc: reorder the attributes
Date: Wed, 16 Aug 2023 10:20:23 +0000
Message-ID: <249505.patch.053a7a827ffb@nixpkgs.nixlore.dev>
In-Reply-To: <249505@nixpkgs.nixlore.dev>
References: <249505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249505/commits/053a7a827ffb4f50a9ac69de18cf725af33d575e
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassxc/default.nix | 72 +++++++++++---------
 1 file changed, 41 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
index 5f20417e6028..e732f3cd27d5 100644
--- a/pkgs/applications/misc/keepassxc/default.nix
+++ b/pkgs/applications/misc/keepassxc/default.nix
@@ -49,18 +49,38 @@ stdenv.mkDerivation rec {
     hash = "sha256-xgrkMz7BCBxjfxHsAz/CFLv1d175LnrAJIOZMM3GmU0=";
   };
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
-    "-Wno-old-style-cast"
-    "-Wno-error"
-    "-D__BIG_ENDIAN__=${if stdenv.isBigEndian then "1" else "0"}"
-  ]);
-
-  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
-
   patches = [
     ./darwin.patch
   ];
 
+  nativeBuildInputs = [
+    asciidoctor
+    cmake
+    pkg-config
+    qttools
+    wrapGAppsHook
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    botan2
+    curl
+    libXi
+    libXtst
+    libargon2
+    minizip
+    pcsclite
+    qrencode
+    qtbase
+    qtsvg
+    readline
+    zlib
+  ]
+  ++ lib.optional (stdenv.isDarwin && withKeePassTouchID) LocalAuthentication
+  ++ lib.optional stdenv.isDarwin qtmacextras
+  ++ lib.optional stdenv.isLinux libusb1
+  ++ lib.optional withKeePassX11 qtx11extras;
+
   cmakeFlags = [
     "-DKEEPASSXC_BUILD_TYPE=Release"
     "-DWITH_GUI_TESTS=ON"
@@ -74,7 +94,19 @@ stdenv.mkDerivation rec {
   ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
   ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
 
+  env = {
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
+      "-Wno-old-style-cast"
+      "-Wno-error"
+      "-D__BIG_ENDIAN__=${if stdenv.isBigEndian then "1" else "0"}"
+    ]);
+    NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
+  };
+
   doCheck = true;
+
+  dontWrapGApps = true;
+
   checkPhase = ''
     runHook preCheck
 
@@ -88,34 +120,12 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  nativeBuildInputs = [ asciidoctor cmake wrapGAppsHook wrapQtAppsHook qttools pkg-config ];
-
-  dontWrapGApps = true;
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '' + lib.optionalString stdenv.isDarwin ''
     wrapQtApp "$out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC"
   '';
 
-  buildInputs = [
-    curl
-    botan2
-    libXi
-    libXtst
-    libargon2
-    minizip
-    pcsclite
-    qrencode
-    qtbase
-    qtsvg
-    readline
-    zlib
-  ]
-  ++ lib.optional (stdenv.isDarwin && withKeePassTouchID) LocalAuthentication
-  ++ lib.optional stdenv.isDarwin qtmacextras
-  ++ lib.optional stdenv.isLinux libusb1
-  ++ lib.optional withKeePassX11 qtx11extras;
-
   passthru.tests = nixosTests.keepassxc;
 
   meta = with lib; {
@@ -127,7 +137,7 @@ stdenv.mkDerivation rec {
       Accessible via native cross-platform GUI, CLI, has browser integration
       using the KeePassXC Browser Extension (https://github.com/keepassxreboot/keepassxc-browser)
     '';
-    homepage = "https://keepassxc.org/";
+    homepage = "https://keepassxc.org";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jonafato paveloom srapenne turion ];
     platforms = platforms.linux ++ platforms.darwin;
