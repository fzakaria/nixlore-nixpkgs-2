From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: switch to meson
Date: Tue, 08 Feb 2022 02:18:40 +0000
Message-ID: <158536.patch.757fd335386a@nixpkgs.nixlore.dev>
In-Reply-To: <158536@nixpkgs.nixlore.dev>
References: <158536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158536/commits/757fd335386a97cc0569f64e7b8e739b5a1cda5e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 119 +++++++++++++++++++----
 1 file changed, 100 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 1860b864fd52..375b8a979057 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -1,8 +1,10 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, scons
+, meson
+, ninja
 , pkg-config
+, python3
 , udev
 , libX11
 , libXcursor
@@ -13,13 +15,33 @@
 , libXi
 , libXext
 , libXfixes
-, freetype
 , openssl
 , alsa-lib
 , libGLU
-, zlib
 , yasm
 , withUdev ? true
+, cacert
+, bullet
+, enet
+, freetype
+# , glslang
+, libogg
+, libpng
+, libtheora
+, libvorbis
+, libwebp
+# , wslay
+, mbedtls
+, miniupnpc
+, libopus
+, pcre2
+# , squish
+, vulkan-loader
+, zlib
+, zstd
+, harfbuzzFull
+, graphite2
+, icu
 }:
 
 let
@@ -31,18 +53,30 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "godot";
-  version = "3.4.2";
+  version = "unstable-2022-02-08";
+
+  outputs = [ "out" "dev" "man" ];
 
   src = fetchFromGitHub {
-    owner = "godotengine";
+    owner = "jpakkane";
     repo = "godot";
-    rev = "${version}-stable";
-    sha256 = "sha256-RVXBFTHiI2yAkXWlHNa/jL8svQgqtsml6RuykhL1qa4=";
+    rev = "f9996d487ef87f279ebd2c3c7cc34b2c7e518665";
+    sha256 = "RtXK/cNeu54EPvKMcN4XZMZJZqhSQklBZTCEyVVoZsg=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  patches = [
+    # ./pkg_config_additions.patch
+    # ./dont_clobber_environment.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
   buildInputs = [
-    scons
     udev
     libX11
     libXcursor
@@ -59,25 +93,70 @@ stdenv.mkDerivation rec {
     libGLU
     zlib
     yasm
+
+    bullet
+    enet
+    freetype
+    # glslang
+    libogg
+    libpng
+    libtheora
+    libvorbis
+    libwebp
+    # wslay
+    mbedtls
+    miniupnpc
+    libopus
+    pcre2
+    # squish
+    vulkan-loader
+    zlib
+    zstd
+    harfbuzzFull
+    graphite2
+    icu
+  ];
+
+  mesonFlags = [
+    # "-Ddebug=true"
+    "-Dbuiltin_bullet=false"
+    "-Dbuiltin_certs=false"
+    "-Dsystem_certs_path=${cacert}/etc/ssl/certs/ca-bundle.crt"
+    "-Dbuiltin_enet=false"
+    "-Dbuiltin_freetype=false"
+    "-Dbuiltin_libogg=false"
+    "-Dbuiltin_libpng=false"
+    "-Dbuiltin_libtheora=false"
+    "-Dbuiltin_libvorbis=false"
+    "-Dbuiltin_libwebp=false"
+    # "-Dbuiltin_squish=false" # not packaged
+    # "-Dbuiltin_vulkan=false" # depends on other libraries
+    "-Dbuiltin_zlib=false"
+    "-Dbuiltin_zstd=false"
+
+    "-Dbuiltin_harfbuzz=false"
+    "-Dbuiltin_graphite=false"
+    # "-Dbuiltin_icu=false" # some tools depend on data file not present in the package
   ];
 
-  patches = [ ./pkg_config_additions.patch ./dont_clobber_environment.patch ];
+  mesonBuildType = "debug";
 
   enableParallelBuilding = true;
 
-  sconsFlags = "target=release_debug platform=x11";
-  preConfigure = ''
-    sconsFlags+=" ${
-      lib.concatStringsSep " "
-      (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options)
-    }"
+  postPatch = ''
+    patchShebangs \
+      core/object/make_virtuals.py \
+      scripts/scons_compat.py
   '';
 
-  outputs = [ "out" "dev" "man" ];
-
   installPhase = ''
+    runHook preInstall
+
+    # Switch back to source directory
+    cd ..
+
     mkdir -p "$out/bin"
-    cp bin/godot.* $out/bin/godot
+    # cp bin/godot.* $out/bin/godot
 
     mkdir "$dev"
     cp -r modules/gdnative/include $dev
@@ -91,6 +170,8 @@ stdenv.mkDerivation rec {
     cp icon.png "$out/share/icons/godot.png"
     substituteInPlace "$out/share/applications/org.godotengine.Godot.desktop" \
       --replace "Exec=godot" "Exec=$out/bin/godot"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
