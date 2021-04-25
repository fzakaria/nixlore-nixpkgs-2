From: "aesyondu" <aesyondu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark on MacOS
Date: Sun, 25 Apr 2021 15:27:29 +0000
Message-ID: <103944.c826342520@nixpkgs.nixlore.dev>
In-Reply-To: <103944@nixpkgs.nixlore.dev>
References: <103944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103944#issuecomment-826342520
X-GitHub-Login: aesyondu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my brief investigation, I noted the following issues (see diff/patch at the bottom):

1. Incorrect regex syntax in awk
2. Missing `snappy-c.h`. I had to add `snappy` for compilation to proceed
3. Missing `zstd.h`. I had to add `zstd` for compilation to proceed.

For issue number 3, I noted that when using the latest zstd version `1.4.9` I encountered a make error immediately. Based on this [macos setup shell script](https://github.com/wireshark/wireshark/blob/c4d6b0f6d718bd5ed80c46a0bb02479492c9a079/tools/macos-setup.sh#L162), I changed the zstd version to `1.4.2`.

It compiled for more than 6 hours, and I was preparing to create a pull request. Unfortuately it reached an error!!!:
```
[ 70%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-ncp2222.c.o
[ 70%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/errno.c.o
[ 70%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-dcerpc-nt.c.o
[ 71%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/packet-snort-config.c.o
[ 71%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/usb.c.o
[ 71%] Building C object epan/dissectors/CMakeFiles/dissectors.dir/dissectors.c.o
[ 71%] Built target dissectors
make: *** [Makefile:160: all] Error 2
builder for '/nix/store/skfsg2dj3jny9v50mq3f5x5jdqg93bcp-wireshark-qt-3.4.4.drv' failed with exit code 2
error: build of '/nix/store/skfsg2dj3jny9v50mq3f5x5jdqg93bcp-wireshark-qt-3.4.4.drv' failed
```
I'm not really sure how to debug this further.

diff/patch
```patch
diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 249d58ceb60..2d31343e096 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -3,6 +3,7 @@
 , libssh, nghttp2, zlib, cmake, makeWrapper
 , withQt ? true, qt5 ? null
 , ApplicationServices, SystemConfiguration, gmp
+, snappy, zstd
 }:
 
 assert withQt  -> qt5  != null;
@@ -37,7 +38,7 @@ in stdenv.mkDerivation {
 
   buildInputs = [
     gettext pcre perl libpcap lua5 libssh nghttp2 openssl libgcrypt
-    libgpgerror gnutls geoip c-ares python3 glib zlib
+    libgpgerror gnutls geoip c-ares python3 glib zlib snappy zstd
   ] ++ optionals withQt  (with qt5; [ qtbase qtmultimedia qtsvg qttools ])
     ++ optionals stdenv.isLinux  [ libcap libnl ]
     ++ optionals stdenv.isDarwin [ SystemConfiguration ApplicationServices gmp ]
@@ -62,7 +63,7 @@ in stdenv.mkDerivation {
     mv $out/bin/Wireshark.app $out/Applications/Wireshark.app
 
     for f in $(find $out/Applications/Wireshark.app/Contents/PlugIns -name "*.so"); do
-        for dylib in $(otool -L $f | awk '/^\t*lib/ {print $1}'); do
+        for dylib in $(otool -L $f | awk '/^\t.*lib/ {print $1}'); do
             install_name_tool -change "$dylib" "$out/lib/$dylib" "$f"
         done
     done
diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 6394ea3338d..49f9a2adebc 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -7,72 +7,44 @@
 
 stdenv.mkDerivation rec {
   pname = "zstd";
-  version = "1.4.9";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "zstd";
+    sha256 = "0ihvkzp9v740sm43wan1f8ah8z29fhiwd4nxq11vp541sf66834g";
     rev = "v${version}";
-    sha256 = "18alxnym54gswsmsr5ra82q4k1q5fyzsyx0jykb2sk2nkpvx7334";
+    repo = "zstd";
+    owner = "facebook";
   };
 
-  nativeBuildInputs = [ cmake ]
-   ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
-  buildInputs = lib.optional stdenv.hostPlatform.isUnix bash;
-
-  patches = [
-    # This patches makes sure we do not attempt to use the MD5 implementation
-    # of the host platform when running the tests
-    ./playtests-darwin.patch
-  ];
-
-  postPatch = lib.optionalString (!static) ''
-    substituteInPlace build/cmake/CMakeLists.txt \
-      --replace 'message(SEND_ERROR "You need to build static library to build tests")' ""
-    substituteInPlace build/cmake/tests/CMakeLists.txt \
-      --replace 'libzstd_static' 'libzstd_shared'
-    sed -i \
-      "1aexport ${lib.optionalString stdenv.isDarwin "DY"}LD_LIBRARY_PATH=$PWD/build_/lib" \
-      tests/playTests.sh
-  '';
+  buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
-  cmakeFlags = [
-    "-DZSTD_BUILD_SHARED:BOOL=${if (!static) then "ON" else "OFF"}"
-    "-DZSTD_BUILD_STATIC:BOOL=${if static then "ON" else "OFF"}"
-    "-DZSTD_PROGRAMS_LINK_SHARED:BOOL=${if (!static) then "ON" else "OFF"}"
-    "-DZSTD_LEGACY_SUPPORT:BOOL=${if legacySupport then "ON" else "OFF"}"
-    "-DZSTD_BUILD_TESTS:BOOL=ON"
+  makeFlags = [
+    "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
   ];
-  cmakeDir = "../build/cmake";
-  dontUseCmakeBuildDir = true;
-  preConfigure = ''
-    mkdir -p build_ && cd $_
-  '';
 
   checkInputs = [ file ];
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    # Patch shebangs for playTests
-    patchShebangs ../programs/zstdgrep
-    ctest -R playTests # The only relatively fast test.
-    runHook postCheck
+  preCheck = ''
+    substituteInPlace tests/playTests.sh \
+      --replace 'MD5SUM="md5 -r"' 'MD5SUM="md5sum"'
   '';
 
+  installFlags = [
+    "PREFIX=$(out)"
+  ];
+
   preInstall = ''
-    substituteInPlace ../programs/zstdgrep \
+    substituteInPlace programs/zstdgrep \
       --replace ":-grep" ":-${gnugrep}/bin/grep" \
-      --replace ":-zstdcat" ":-$bin/bin/zstdcat"
+      --replace ":-zstdcat" ":-$out/bin/zstdcat"
 
-    substituteInPlace ../programs/zstdless \
-      --replace "zstdcat" "$bin/bin/zstdcat"
+    substituteInPlace programs/zstdless \
+      --replace "zstdcat" "$out/bin/zstdcat"
   '';
 
-  outputs = [ "bin" "dev" ]
-    ++ lib.optional stdenv.hostPlatform.isUnix "man"
-    ++ [ "out" ];
+  enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     description = "Zstandard real-time compression algorithm";
     longDescription = ''
       Zstd, short for Zstandard, is a fast lossless compression algorithm,
@@ -83,11 +55,11 @@ stdenv.mkDerivation rec {
       speed is preserved and remain roughly the same at all settings, a
       property shared by most LZ compression algorithms, such as zlib.
     '';
-    homepage = "https://facebook.github.io/zstd/";
-    changelog = "https://github.com/facebook/zstd/blob/v${version}/CHANGELOG";
+    homepage = https://facebook.github.io/zstd/;
     license = with licenses; [ bsd3 ]; # Or, at your opinion, GPL-2.0-only.
 
-    platforms = platforms.all;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ orivej ];
   };
 }
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 016ffb025a6..24882593b91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23098,6 +23098,8 @@ in
   wireshark = callPackage ../applications/networking/sniffers/wireshark {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices SystemConfiguration;
     libpcap = libpcap.override { withBluez = stdenv.isLinux; };
+    snappy = snappy;
+    zstd = zstd;
   };
   wireshark-qt = wireshark;
```
