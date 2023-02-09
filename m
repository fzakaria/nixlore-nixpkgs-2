From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] native-image-installable-svm: init at 22.3.0
Date: Thu, 09 Feb 2023 22:21:41 +0000
Message-ID: <215583.patch.256195c07a7d@nixpkgs.nixlore.dev>
In-Reply-To: <215583@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583/commits/256195c07a7d4c191d0435919bb9c1f575b09339
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also refactor the buildGraalvm derivation, allowing it to compose with
the other products.
---
 .../build-graalvm-native-image/default.nix    |  2 +-
 .../community-edition/buildGraalvm.nix        | 32 ++++++--
 .../community-edition/buildGraalvmProduct.nix | 75 +++++++++++++++++++
 .../graalvm/community-edition/default.nix     | 70 ++++++++++++++++-
 4 files changed, 169 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix

diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
index 64c6568e1bc2..019055332024 100644
--- a/pkgs/build-support/build-graalvm-native-image/default.nix
+++ b/pkgs/build-support/build-graalvm-native-image/default.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation (args // {
     # default to executable name
     mainProgram = executable;
     # need to have native-image-installable-svm available
-    broken = !(builtins.elem "native-image-installable-svm" graalvmDrv.products);
+    broken = !(builtins.any (p: (p.product or "") == "native-image-installable-svm") graalvmDrv.products);
   } // meta;
 })
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 9161f21c8559..eb9ec0d72d84 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -9,17 +9,22 @@
 , gtk3
 , gtkSupport ? stdenv.isLinux
 , makeWrapper
+, setJavaClassPath
 , unzip
 , xorg
 , zlib
 }:
 { javaVersion
 , meta ? { }
+, products ? [ ]
 , ... } @ args:
 
 let
   runtimeLibraryPath = lib.makeLibraryPath
     ([ cups ] ++ lib.optionals gtkSupport [ cairo glib gtk3 ]);
+  mapProducts = key: default: (map (p: p.${key} or default) products);
+  mapProductsList = key: mapProducts key [ ];
+  concatProducts = key: lib.concatStringsSep "\n" (mapProducts key "");
 in
 stdenv.mkDerivation (args // {
   pname = "graalvm${javaVersion}-ce";
@@ -54,10 +59,20 @@ stdenv.mkDerivation (args // {
     runHook postUnpack
   '';
 
+  postUnpack = ''
+    for product in ${toString products}; do
+      cp -Rv $product/* $out
+    done
+  '';
+
   dontStrip = true;
 
   nativeBuildInputs = [ unzip makeWrapper ]
-    ++ lib.optional stdenv.isLinux autoPatchelfHook;
+    ++ lib.optional stdenv.isLinux autoPatchelfHook
+    ++ mapProductsList "nativeBuildInputs";
+
+  propagatedBuildInputs = [ setJavaClassPath ]
+    ++ mapProductsList "propagatedBuildInputs";
 
   buildInputs = [
     alsa-lib # libasound.so wanted by lib/libjsound.so
@@ -69,11 +84,12 @@ stdenv.mkDerivation (args // {
     xorg.libXrender
     xorg.libXtst
     zlib
-  ];
+  ] ++ mapProductsList "buildInputs";
 
+  preInstall = concatProducts "preInstall";
   postInstall = ''
     # jni.h expects jni_md.h to be in the header search path.
-    ln -s $out/include/linux/*_md.h $out/include/
+    ln -sf $out/include/linux/*_md.h $out/include/
 
     # copy-paste openjdk's preFixup
     # Set JAVA_HOME automatically.
@@ -81,17 +97,17 @@ stdenv.mkDerivation (args // {
     cat > $out/nix-support/setup-hook << EOF
       if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
     EOF
-  '';
+  '' + concatProducts "postInstall";
 
-  postFixup = lib.optionalString (stdenv.isLinux) ''
+  preFixup = lib.optionalString (stdenv.isLinux) ''
     # Find all executables in any directory that contains '/bin/'
     for bin in $(find "$out" -executable -type f -wholename '*/bin/*'); do
       wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
     done
-  '';
+  '' + concatProducts "preFixup";
+  postFixup = concatProducts "postFixup";
 
   doInstallCheck = true;
-
   installCheckPhase = ''
     runHook preInstallCheck
 
@@ -110,6 +126,8 @@ stdenv.mkDerivation (args // {
     echo "Testing GraalVM"
     $out/bin/java -XX:+UnlockExperimentalVMOptions -XX:+EnableJVMCI -XX:+UseJVMCICompiler HelloWorld | fgrep 'Hello World'
 
+    ${concatProducts "installCheckPhase"}
+
     runHook postInstallCheck
   '';
 
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
new file mode 100644
index 000000000000..9a469e04b254
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
@@ -0,0 +1,75 @@
+{ lib
+, stdenv
+, autoPatchelfHook
+, makeWrapper
+, perl
+, unzip
+, zlib
+}:
+{ product
+, javaVersion
+, extraBuildInputs ? [ ]
+, meta ? { }
+, passthru ? { }
+, ... } @ args:
+
+stdenv.mkDerivation (args // {
+  pname = "${product}-java${javaVersion}";
+
+  nativeBuildInputs = [ perl unzip makeWrapper ]
+    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+
+  buildInputs = [
+    stdenv.cc.cc.lib # libstdc++.so.6
+    zlib
+  ] ++ extraBuildInputs;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    unpack_jar() {
+      local jar="$1"
+      unzip -q -o "$jar" -d "$out"
+      perl -ne 'use File::Path qw(make_path);
+                use File::Basename qw(dirname);
+                if (/^(.+) = (.+)$/) {
+                  make_path dirname("$ENV{out}/$1");
+                  symlink $2, "$ENV{out}/$1";
+                }' "$out/META-INF/symlinks"
+      perl -ne 'if (/^(.+) = ([r-])([w-])([x-])([r-])([w-])([x-])([r-])([w-])([x-])$/) {
+                  my $mode = ($2 eq 'r' ? 0400 : 0) + ($3 eq 'w' ? 0200 : 0) + ($4  eq 'x' ? 0100 : 0) +
+                              ($5 eq 'r' ? 0040 : 0) + ($6 eq 'w' ? 0020 : 0) + ($7  eq 'x' ? 0010 : 0) +
+                              ($8 eq 'r' ? 0004 : 0) + ($9 eq 'w' ? 0002 : 0) + ($10 eq 'x' ? 0001 : 0);
+                  chmod $mode, "$ENV{out}/$1";
+                }' "$out/META-INF/permissions"
+      rm -rf "$out/META-INF"
+    }
+
+    mkdir -p "$out"
+
+    unpack_jar "$src"
+
+    runHook postUnpack
+  '';
+
+  dontInstall = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  passthru = { inherit product; } // passthru;
+
+  meta = with lib; ({
+    homepage = "https://www.graalvm.org/";
+    description = "High-Performance Polyglot VM (Product: ${product})";
+    license = with licenses; [ upl gpl2Classpath bsd3 ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [
+      bandresen
+      hlolli
+      glittershark
+      babariviere
+      ericdallo
+      thiagokokada
+    ];
+  } // meta);
+})
diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index 3c2e7c5e41c7..bccbe6f133a4 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -1,7 +1,15 @@
-{ stdenv, callPackage, fetchurl }:
+{ lib
+, stdenv
+, callPackage
+, fetchurl
+, gcc
+, glibc
+, zlib
+}:
 
 let
-  buildGraalvm = callPackage (import ./buildGraalvm.nix) { };
+  buildGraalvm = callPackage ./buildGraalvm.nix { };
+  buildGraalvmProduct = callPackage ./buildGraalvmProduct.nix { };
   sources = javaVersion: builtins.fromJSON (builtins.readFile (./. + "/graalvm${javaVersion}-ce-sources.json"));
 in
 rec {
@@ -10,6 +18,35 @@ rec {
     javaVersion = "11";
     src = fetchurl (sources javaVersion).${stdenv.system}.${"graalvm-ce|java${javaVersion}|${version}"};
     meta.platforms = builtins.attrNames (sources javaVersion);
+    products = [ native-image-installable-svm-java11 ];
+  };
+
+  native-image-installable-svm-java11 = buildGraalvmProduct rec {
+    product = "native-image-installable-svm";
+    javaVersion = "11";
+    version = "22.3.0";
+    src = fetchurl (sources javaVersion).${stdenv.system}.${"${product}|java${javaVersion}|${version}"};
+    postInstall = lib.optionalString stdenv.isLinux ''
+      wrapProgram $out/bin/native-image \
+        --prefix PATH : ${lib.makeBinPath [ gcc ]} \
+        ${lib.concatStringsSep " "
+          (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") [ glibc glibc.static zlib.static ])}
+    '';
+    installCheckPhase = ''
+      echo "Ahead-Of-Time compilation"
+      $out/bin/native-image -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
+      ./helloworld | fgrep 'Hello World'
+
+      ${lib.optionalString stdenv.isLinux ''
+        echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
+        $out/bin/native-image -H:+StaticExecutableWithDynamicLibC HelloWorld
+        ./helloworld | fgrep 'Hello World'
+
+        echo "Ahead-Of-Time compilation with --static"
+        $out/bin/native-image --static HelloWorld
+        ./helloworld | fgrep 'Hello World'
+      ''}
+    '';
   };
 
   graalvm17-ce = buildGraalvm rec {
@@ -17,5 +54,34 @@ rec {
     javaVersion = "17";
     src = fetchurl (sources javaVersion).${stdenv.system}.${"graalvm-ce|java${javaVersion}|${version}"};
     meta.platforms = builtins.attrNames (sources javaVersion);
+    products = [ native-image-installable-svm-java11 ];
+  };
+
+  native-image-installable-svm-java17 = buildGraalvmProduct rec {
+    product = "native-image-installable-svm";
+    javaVersion = "17";
+    version = "22.3.0";
+    src = fetchurl (sources javaVersion).${stdenv.system}.${"${product}|java${javaVersion}|${version}"};
+    postInstall = lib.optionalString stdenv.isLinux ''
+      wrapProgram $out/bin/native-image \
+        --prefix PATH : ${lib.makeBinPath [ gcc ]} \
+        ${lib.concatStringsSep " "
+          (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") [ glibc glibc.static zlib.static ])}
+    '';
+    installCheckPhase = ''
+      echo "Ahead-Of-Time compilation"
+      $out/bin/native-image -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
+      ./helloworld | fgrep 'Hello World'
+
+      ${lib.optionalString stdenv.isLinux ''
+        echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
+        $out/bin/native-image -H:+StaticExecutableWithDynamicLibC HelloWorld
+        ./helloworld | fgrep 'Hello World'
+
+        echo "Ahead-Of-Time compilation with --static"
+        $out/bin/native-image --static HelloWorld
+        ./helloworld | fgrep 'Hello World'
+      ''}
+    '';
   };
 }
