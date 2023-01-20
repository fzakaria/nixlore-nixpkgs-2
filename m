From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pacakge `gimpPlugins.gmic` failed to build
Date: Fri, 20 Jan 2023 15:37:43 +0000
Message-ID: <211721.c1398571834@nixpkgs.nixlore.dev>
In-Reply-To: <211721@nixpkgs.nixlore.dev>
References: <211721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211721#issuecomment-1398571834
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, tried but had a compilation issue:
```
diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index a937ea51784..0e6d0b0adb4 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -2,7 +2,6 @@
 , mkDerivation
 , variant ? "standalone"
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , pkg-config
 , ninja
@@ -59,13 +58,13 @@ assert lib.assertMsg (builtins.all (d: d != null) variants.${variant}.extraDeps
 
 mkDerivation rec {
   pname = "gmic-qt${lib.optionalString (variant != "standalone") "-${variant}"}";
-  version = "3.1.6";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "c-koi";
     repo = "gmic-qt";
     rev = "v.${version}";
-    sha256 = "sha256-/5wDHvJSMgEheg8YV4W40wUiHz25emIoFnGdfO8i92g=";
+    sha256 = "sha256-I5XC7zbDyBPFj4zul9rshoyeVV0hRQQ3aZQzEvYrgdc=";
   };
 
   nativeBuildInputs = [
@@ -95,15 +94,6 @@ mkDerivation rec {
     "-DENABLE_SYSTEM_GMIC:BOOL=ON"
   ];
 
-  patches = [
-    # NOTE: this should be removed when a new version is released.
-    (fetchpatch {
-      name = "fix_filter_translation_scripts.patch";
-      url = "https://github.com/c-koi/gmic-qt/commit/ccb9f29eda239d0c80663593cd90a6548c935b39.patch";
-      sha256 = "sha256-OzuJ6yGuDJweQ+1uin/pmJqZV79bN9E1Zuo+0iciwzg=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs \
       translations/filters/csv2ts.sh \
```
Error:
```
[61/96] Building CXX object CMakeFiles/gmic_qt.dir/src/HeadlessProcessor.cpp.o
FAILED: CMakeFiles/gmic_qt.dir/src/HeadlessProcessor.cpp.o 
/nix/store/h4xripzh81wc3wizprjiypfj7sjcj73j-gcc-wrapper-12.2.0/bin/g++ -DGMIC_HOST=standalone -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_DEBUG_OUTPUT -DQT_WIDGETS_LIB -D_IS_LINUX_ -D_IS_UNIX_ -Dcimg_appname=\"gmic\" -Dcimg_display=1 -Dcimg_use_abort -Dcimg_use_cpp11=1 -Dcimg_use_curl -Dcimg_use_fftw3 -Dcimg_use_openmp -Dcimg_use_png -Dcimg_use_vt100 -Dcimg_use_zlib -Dgmic_community -Dgmic_gui -Dgmic_is_parallel -I/build/source/build -I/build/source -I/build/source/build/gmic_qt_autogen/include -I/build/source/src -isystem /nix/store/s03hssb0lv69357s1nd00pdpf9yf4xbf-qtbase-5.15.8-dev/include/QtCore -isystem /nix/store/s03hssb0lv69357s1nd00pdpf9yf4xbf-qtbase-5.15.8-dev/./mkspecs/linux-g++ -isystem /nix/store/s03hssb0lv69357s1nd00pdpf9yf4xbf-qtbase-5.15.8-dev/include/QtWidgets -isystem /nix/store/s03hssb0lv69357s1nd00pdpf9yf4xbf-qtbase-5.15.8-dev/include/QtGui -isystem /nix/store/s03hssb0lv69357s1nd00pdpf9yf4xbf-qtbase-5.15.8-dev/include/QtNetwork -DNDEBUG -Ofast -fopenmp -fPIC -std=gnu++11 -MD -MT CMakeFiles/gmic_qt.dir/src/HeadlessProcessor.cpp.o -MF CMakeFiles/gmic_qt.dir/src/HeadlessProcessor.cpp.o.d -o CMakeFiles/gmic_qt.dir/src/HeadlessProcessor.cpp.o -c /build/source/src/HeadlessProcessor.cpp
/build/source/src/HeadlessProcessor.cpp: In member function 'void GmicQt::HeadlessProcessor::startProcessing()':
/build/source/src/HeadlessProcessor.cpp:154:22: error: no matching function for call to 'gmic_library::gmic_list<float>::assign()'
  154 |   _gmicImages->assign();
      |   ~~~~~~~~~~~~~~~~~~~^~
In file included from /build/source/src/HeadlessProcessor.cpp:43:
/nix/store/921zg9g89yjrb7q34bmja7gcil01a5y6-gmic-3.2.0-dev/include/gmic.h:151:19: note: candidate: 'gmic_library::gmic_list<T>& gmic_library::gmic_list<T>::assign(unsigned int) [with T = float]'
  151 |     gmic_list<T>& assign(const unsigned int n);
      |                   ^~~~~~
/nix/store/921zg9g89yjrb7q34bmja7gcil01a5y6-gmic-3.2.0-dev/include/gmic.h:151:19: note:   candidate expects 1 argument, 0 provided
ninja: build stopped: subcommand failed.
```
