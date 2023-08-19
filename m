From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] support aarch64 for JCEF
Date: Sat, 19 Aug 2023 10:51:34 +0000
Message-ID: <250167.patch.14018c016300@nixpkgs.nixlore.dev>
In-Reply-To: <250167@nixpkgs.nixlore.dev>
References: <250167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250167/commits/14018c0163004231406c255e4250811b0229f2c1
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/default.nix       | 151 +++++++++++-------
 .../compilers/jetbrains-jdk/jcef.nix          | 115 +++++++++----
 2 files changed, 177 insertions(+), 89 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 377f66ca97bc..2c97c741ea79 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -49,45 +49,76 @@ openjdk17.overrideAttrs (oldAttrs: rec {
   BOOT_JDK = openjdk17-bootstrap.home;
   SOURCE_DATE_EPOCH = 1666098567;
 
-  patches = [];
+  patches = [ ];
 
   # Configure is done in build phase
   configurePhase = "true";
 
-  buildPhase = ''
-    runHook preBuild
+  buildPhase =
+    if stdenv.isAarch64 then ''
+      runHook preBuild
+
+      mkdir -p jcef_linux_aarch64/jmods
+      cp ${jetbrains.jcef}/* jcef_linux_aarch64/jmods
+
+      sed \
+          -e "s/OPENJDK_TAG=.*/OPENJDK_TAG=${openjdkTag}/" \
+          -e "s/SOURCE_DATE_EPOCH=.*//" \
+          -e "s/export SOURCE_DATE_EPOCH//" \
+          -i jb/project/tools/common/scripts/common.sh
+      sed -i "s/STATIC_CONF_ARGS/STATIC_CONF_ARGS \$configureFlags/" jb/project/tools/linux/scripts/mkimages_aarch64.sh
+      sed \
+          -e "s/create_image_bundle \"jb/#/" \
+          -e "s/echo Creating /exit 0 #/" \
+          -i jb/project/tools/linux/scripts/mkimages_aarch64.sh
+
+      patchShebangs .
+      ./jb/project/tools/linux/scripts/mkimages_aarch64.sh ${build} ${if debugBuild then "fd" else "jcef"}
+
+      runHook postBuild
+    '' else ''
+      runHook preBuild
+
+      mkdir -p jcef_linux_x64/jmods
+      cp ${jetbrains.jcef}/* jcef_linux_x64/jmods
+
+      sed \
+          -e "s/OPENJDK_TAG=.*/OPENJDK_TAG=${openjdkTag}/" \
+          -e "s/SOURCE_DATE_EPOCH=.*//" \
+          -e "s/export SOURCE_DATE_EPOCH//" \
+          -i jb/project/tools/common/scripts/common.sh
+      sed -i "s/STATIC_CONF_ARGS/STATIC_CONF_ARGS \$configureFlags/" jb/project/tools/linux/scripts/mkimages_x64.sh
+      sed \
+          -e "s/create_image_bundle \"jb/#/" \
+          -e "s/echo Creating /exit 0 #/" \
+          -i jb/project/tools/linux/scripts/mkimages_x64.sh
+
+      patchShebangs .
+      ./jb/project/tools/linux/scripts/mkimages_x64.sh ${build} ${if debugBuild then "fd" else "jcef"}
+
+      runHook postBuild
 
-    mkdir -p jcef_linux_x64/jmods
-    cp ${jetbrains.jcef}/* jcef_linux_x64/jmods
-
-    sed \
-        -e "s/OPENJDK_TAG=.*/OPENJDK_TAG=${openjdkTag}/" \
-        -e "s/SOURCE_DATE_EPOCH=.*//" \
-        -e "s/export SOURCE_DATE_EPOCH//" \
-        -i jb/project/tools/common/scripts/common.sh
-    sed -i "s/STATIC_CONF_ARGS/STATIC_CONF_ARGS \$configureFlags/" jb/project/tools/linux/scripts/mkimages_x64.sh
-    sed \
-        -e "s/create_image_bundle \"jb/#/" \
-        -e "s/echo Creating /exit 0 #/" \
-        -i jb/project/tools/linux/scripts/mkimages_x64.sh
-
-    patchShebangs .
-    ./jb/project/tools/linux/scripts/mkimages_x64.sh ${build} ${if debugBuild then "fd" else "jcef"}
-
-    runHook postBuild
-  '';
-
-  installPhase = let
-    buildType = if debugBuild then "fastdebug" else "release";
-    debugSuffix = lib.optionalString debugBuild "-fastdebug";
-    jcefSuffix = lib.optionalString (!debugBuild) "_jcef";
-  in ''
-    runHook preInstall
+    '';
 
-    mv build/linux-x86_64-server-${buildType}/images/jdk/man build/linux-x86_64-server-${buildType}/images/jbrsdk${jcefSuffix}-${javaVersion}-linux-x64${debugSuffix}-b${build}
-    rm -rf build/linux-x86_64-server-${buildType}/images/jdk
-    mv build/linux-x86_64-server-${buildType}/images/jbrsdk${jcefSuffix}-${javaVersion}-linux-x64${debugSuffix}-b${build} build/linux-x86_64-server-${buildType}/images/jdk
-  '' + oldAttrs.installPhase + "runHook postInstall";
+  installPhase =
+    let
+      buildType = if debugBuild then "fastdebug" else "release";
+      debugSuffix = lib.optionalString debugBuild "-fastdebug";
+      jcefSuffix = lib.optionalString (!debugBuild) "_jcef";
+    in
+    (if stdenv.isAarch64 then ''
+      runHook preInstall
+
+      mv build/linux-aarch64-server-${buildType}/images/jdk/man build/linux-aarch64-server-${buildType}/images/jbrsdk${jcefSuffix}-${javaVersion}-linux-aarch64${debugSuffix}-b${build}
+      rm -rf build/linux-aarch64-server-${buildType}/images/jdk
+      mv build/linux-aarch64-server-${buildType}/images/jbrsdk${jcefSuffix}-${javaVersion}-linux-aarch64${debugSuffix}-b${build} build/linux-aarch64-server-${buildType}/images/jdk
+    '' else ''
+      runHook preInstall
+
+      mv build/linux-x86_64-server-${buildType}/images/jdk/man build/linux-x86_64-server-${buildType}/images/jbrsdk${jcefSuffix}-${javaVersion}-linux-x64${debugSuffix}-b${build}
+      rm -rf build/linux-x86_64-server-${buildType}/images/jdk
+      mv build/linux-x86_64-server-${buildType}/images/jbrsdk${jcefSuffix}-${javaVersion}-linux-x64${debugSuffix}-b${build} build/linux-x86_64-server-${buildType}/images/jdk
+    '') + oldAttrs.installPhase + "runHook postInstall";
 
   postInstall = ''
     chmod +x $out/lib/openjdk/lib/chrome-sandbox
@@ -96,40 +127,40 @@ openjdk17.overrideAttrs (oldAttrs: rec {
   dontStrip = debugBuild;
 
   postFixup = ''
-      # Build the set of output library directories to rpath against
-      LIBDIRS="${lib.makeLibraryPath [
-        libXdamage libXxf86vm libXrandr libXi libXcursor libXrender libX11 libXext libxcb
-        nss nspr libdrm mesa wayland udev
-      ]}"
-      for output in $outputs; do
-        if [ "$output" = debug ]; then continue; fi
-        LIBDIRS="$(find $(eval echo \$$output) -name \*.so\* -exec dirname {} \+ | sort -u | tr '\n' ':'):$LIBDIRS"
-      done
-      # Add the local library paths to remove dependencies on the bootstrap
-      for output in $outputs; do
-        if [ "$output" = debug ]; then continue; fi
-        OUTPUTDIR=$(eval echo \$$output)
-        BINLIBS=$(find $OUTPUTDIR/bin/ -type f; find $OUTPUTDIR -name \*.so\*)
-        echo "$BINLIBS" | while read i; do
-          patchelf --set-rpath "$LIBDIRS:$(patchelf --print-rpath "$i")" "$i" || true
-          patchelf --shrink-rpath "$i" || true
-        done
+    # Build the set of output library directories to rpath against
+    LIBDIRS="${lib.makeLibraryPath [
+      libXdamage libXxf86vm libXrandr libXi libXcursor libXrender libX11 libXext libxcb
+      nss nspr libdrm mesa wayland udev
+    ]}"
+    for output in $outputs; do
+      if [ "$output" = debug ]; then continue; fi
+      LIBDIRS="$(find $(eval echo \$$output) -name \*.so\* -exec dirname {} \+ | sort -u | tr '\n' ':'):$LIBDIRS"
+    done
+    # Add the local library paths to remove dependencies on the bootstrap
+    for output in $outputs; do
+      if [ "$output" = debug ]; then continue; fi
+      OUTPUTDIR=$(eval echo \$$output)
+      BINLIBS=$(find $OUTPUTDIR/bin/ -type f; find $OUTPUTDIR -name \*.so\*)
+      echo "$BINLIBS" | while read i; do
+        patchelf --set-rpath "$LIBDIRS:$(patchelf --print-rpath "$i")" "$i" || true
+        patchelf --shrink-rpath "$i" || true
       done
-    '';
+    done
+  '';
 
   nativeBuildInputs = [ git autoconf unzip rsync ] ++ oldAttrs.nativeBuildInputs;
 
   meta = with lib; {
     description = "An OpenJDK fork to better support Jetbrains's products.";
     longDescription = ''
-     JetBrains Runtime is a runtime environment for running IntelliJ Platform
-     based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
-     based on OpenJDK project with some modifications. These modifications
-     include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
-     support, ligatures, some fixes for native crashes not presented in
-     official build, and other small enhancements.
-     JetBrains Runtime is not a certified build of OpenJDK. Please, use at
-     your own risk.
+      JetBrains Runtime is a runtime environment for running IntelliJ Platform
+      based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
+      based on OpenJDK project with some modifications. These modifications
+      include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
+      support, ligatures, some fixes for native crashes not presented in
+      official build, and other small enhancements.
+      JetBrains Runtime is not a certified build of OpenJDK. Please, use at
+      your own risk.
     '';
     homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
     inherit (openjdk17.meta) license platforms mainProgram;
diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 165c9bea58ee..89a034dd6651 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -73,6 +73,25 @@ let rpath = lib.makeLibraryPath [
 ];
 
 buildType = if debugBuild then "Debug" else "Release";
+lookupTable = {
+  "x86_64-linux" = {
+    clang_format_version = "dd736afb28430c9782750fc0fd5f0ed497399263";
+    clang_format_sha256 = "sha256-4H6FVO9jdZtxH40CSfS+4VESAHgYgYxfCBFSMHdT0hE=";
+    cef_platform = "linux64";
+    cef_sha256 = "sha256-r+zXTmDN5s/bYLvbCnHufYdXIqQmCDlbWgs5pdOpLTw=";
+  };
+  "aarch64-linux" = {
+    clang_format_version = "dd736afb28430c9782750fc0fd5f0ed497399263";
+    clang_format_sha256 = "sha256-4H6FVO9jdZtxH40CSfS+4VESAHgYgYxfCBFSMHdT0hE=";
+    cef_platform = "linuxarm64";
+    cef_sha256 = "sha256-gCDIfWsysXE8lHn7H+YM3Jag+mdbWwTQpJf0GKdXEVs=";
+  };
+};
+
+cef_platform = lookupTable.${builtins.currentSystem}.cef_platform;
+cef_sha256 = lookupTable.${builtins.currentSystem}.cef_sha256;
+clang_format_version = lookupTable.${builtins.currentSystem}.clang_format_version;
+clang_format_sha256 = lookupTable.${builtins.currentSystem}.clang_format_sha256;
 
 in stdenv.mkDerivation rec {
   pname = "jcef-jetbrains";
@@ -92,46 +111,74 @@ in stdenv.mkDerivation rec {
     hash = "sha256-3HuW8upR/bZoK8euVti2KpCZh9xxfqgyHmgoG1NjxOI=";
   };
   cef-bin = let
-    fileName = "cef_binary_111.2.1+g870da30+chromium-111.0.5563.64_linux64_minimal";
-    urlName = builtins.replaceStrings ["+"] ["%2B"] fileName;
+    fileName = "cef_binary_111.2.1+g870da30+chromium-111.0.5563.64_${cef_platform}_minimal";
+    urlName = builtins.replaceStrings [ "+" ] [ "%2B" ] fileName;
   in fetchzip rec {
     name = fileName;
     url = "https://cef-builds.spotifycdn.com/${urlName}.tar.bz2";
-    hash = "sha256-r+zXTmDN5s/bYLvbCnHufYdXIqQmCDlbWgs5pdOpLTw=";
+    hash = "${cef_sha256}";
   };
   clang-fmt = fetchurl {
-    url = "https://storage.googleapis.com/chromium-clang-format/dd736afb28430c9782750fc0fd5f0ed497399263";
-    hash = "sha256-4H6FVO9jdZtxH40CSfS+4VESAHgYgYxfCBFSMHdT0hE=";
+    url = "https://storage.googleapis.com/chromium-clang-format/${clang_format_version}";
+    hash = "${clang_format_sha256}";
   };
+  configurePhase =
+    if stdenv.isAarch64 then ''
+      runHook preConfigure
 
-  configurePhase = ''
-    runHook preConfigure
+      patchShebangs .
 
-    patchShebangs .
+      cp -r ${cef-bin} third_party/cef/${cef-bin.name}
+      chmod +w -R third_party/cef/${cef-bin.name}
+      patchelf third_party/cef/${cef-bin.name}/${buildType}/libcef.so --set-rpath "${rpath}" --add-needed libudev.so
+      patchelf third_party/cef/${cef-bin.name}/${buildType}/chrome-sandbox --set-interpreter $(cat $NIX_BINTOOLS/nix-support/dynamic-linker)
+      sed 's/-O0/-O2/' -i third_party/cef/${cef-bin.name}/cmake/cef_variables.cmake
 
-    cp -r ${cef-bin} third_party/cef/${cef-bin.name}
-    chmod +w -R third_party/cef/${cef-bin.name}
-    patchelf third_party/cef/${cef-bin.name}/${buildType}/libcef.so --set-rpath "${rpath}" --add-needed libudev.so
-    patchelf third_party/cef/${cef-bin.name}/${buildType}/chrome-sandbox --set-interpreter $(cat $NIX_BINTOOLS/nix-support/dynamic-linker)
-    sed 's/-O0/-O2/' -i third_party/cef/${cef-bin.name}/cmake/cef_variables.cmake
+      sed \
+        -e 's|os.path.isdir(os.path.join(path, \x27.git\x27))|True|' \
+        -e 's|"%s rev-parse %s" % (git_exe, branch)|"echo '${rev}'"|' \
+        -e 's|"%s config --get remote.origin.url" % git_exe|"echo 'https://github.com/jetbrains/jcef'"|' \
+        -e 's|"%s rev-list --count %s" % (git_exe, branch)|"echo '${version}'"|' \
+        -i tools/git_util.py
 
-    sed \
-      -e 's|os.path.isdir(os.path.join(path, \x27.git\x27))|True|' \
-      -e 's|"%s rev-parse %s" % (git_exe, branch)|"echo '${rev}'"|' \
-      -e 's|"%s config --get remote.origin.url" % git_exe|"echo 'https://github.com/jetbrains/jcef'"|' \
-      -e 's|"%s rev-list --count %s" % (git_exe, branch)|"echo '${version}'"|' \
-      -i tools/git_util.py
+      cp ${clang-fmt} tools/buildtools/linux64/clang-format
+      chmod +w tools/buildtools/linux64/clang-format
 
-    cp ${clang-fmt} tools/buildtools/linux64/clang-format
-    chmod +w tools/buildtools/linux64/clang-format
+      mkdir jcef_build
+      cd jcef_build
 
-    mkdir jcef_build
-    cd jcef_build
+      cmake -G "Ninja" -DPROJECT_ARCH="arm64" -DCMAKE_BUILD_TYPE=${buildType} ..
 
-    cmake -G "Ninja" -DPROJECT_ARCH="x86_64" -DCMAKE_BUILD_TYPE=${buildType} ..
+      runHook postConfigure
+    '' else ''
+      runHook preConfigure
 
-    runHook postConfigure
-  '';
+      patchShebangs .
+
+      cp -r ${cef-bin} third_party/cef/${cef-bin.name}
+      chmod +w -R third_party/cef/${cef-bin.name}
+      patchelf third_party/cef/${cef-bin.name}/${buildType}/libcef.so --set-rpath "${rpath}" --add-needed libudev.so
+      patchelf third_party/cef/${cef-bin.name}/${buildType}/chrome-sandbox --set-interpreter $(cat $NIX_BINTOOLS/nix-support/dynamic-linker)
+      sed 's/-O0/-O2/' -i third_party/cef/${cef-bin.name}/cmake/cef_variables.cmake
+
+      sed \
+        -e 's|os.path.isdir(os.path.join(path, \x27.git\x27))|True|' \
+        -e 's|"%s rev-parse %s" % (git_exe, branch)|"echo '${rev}'"|' \
+        -e 's|"%s config --get remote.origin.url" % git_exe|"echo 'https://github.com/jetbrains/jcef'"|' \
+        -e 's|"%s rev-list --count %s" % (git_exe, branch)|"echo '${version}'"|' \
+        -i tools/git_util.py
+
+      cp ${clang-fmt} tools/buildtools/linux64/clang-format
+      chmod +w tools/buildtools/linux64/clang-format
+
+      mkdir jcef_build
+      cd jcef_build
+
+      cmake -G "Ninja" -DPROJECT_ARCH="x86_64" -DCMAKE_BUILD_TYPE=${buildType} ..
+
+      runHook postConfigure
+
+    '';
 
   outputs = [ "out" "unpacked" ];
 
@@ -149,7 +196,7 @@ in stdenv.mkDerivation rec {
     export JB_TOOLS_DIR=$(realpath ../jb/tools)
     export JB_TOOLS_OS_DIR=$JB_TOOLS_DIR/linux
     export OUT_CLS_DIR=$(realpath ../out/linux64)
-    export TARGET_ARCH=x86_64 DEPS_ARCH=amd64
+    export TARGET_ARCH=${if stdenv.isAarch64 then "arm64" else "x86_64"} DEPS_ARCH=${if stdenv.isAarch64 then "arm64" else "amd64"}
     export OS=linux
     export JOGAMP_DIR="$JCEF_ROOT_DIR"/third_party/jogamp/jar
 
@@ -183,7 +230,12 @@ in stdenv.mkDerivation rec {
     jar uf gluegen-rt.jar module-info.class
     rm module-info.class module-info.java
     mkdir lib
-    extract_jar "$JOGAMP_DIR"/gluegen-rt-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
+
+    # see https://github.com/JetBrains/jcef/commit/f3b787e3326c1915d663abded7f055c0866f32ec
+    if [ "$OS" == "macosx" ] || [ "$TARGET_ARCH" == "x86_64" ]; then
+        extract_jar "$JOGAMP_DIR"/gluegen-rt-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
+    fi
+    jmod create --class-path gluegen-rt.jar --libs lib gluegen.rt.jmod
 
     cd ../jogl
     cp "$JOGAMP_DIR"/gluegen-rt.jar .
@@ -193,7 +245,12 @@ in stdenv.mkDerivation rec {
     jar uf jogl-all.jar module-info.class
     rm module-info.class module-info.java
     mkdir lib
-    extract_jar "$JOGAMP_DIR"/jogl-all-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
+
+    # see https://github.com/JetBrains/jcef/commit/f3b787e3326c1915d663abded7f055c0866f32ec
+    if [ "$OS" == "macosx" ] || [ "$TARGET_ARCH" == "x86_64" ]; then
+       extract_jar "$JOGAMP_DIR"/jogl-all-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
+    fi
+    jmod create --module-path . --class-path jogl-all.jar --libs lib jogl.all.jmod
 
     cd ../jcef
     cp "$OUT_CLS_DIR"/jcef.jar .
