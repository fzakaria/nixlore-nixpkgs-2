From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] native-image-installable-svm: move it to its own file
Date: Thu, 09 Feb 2023 22:21:42 +0000
Message-ID: <215583.patch.58bfc885bf1b@nixpkgs.nixlore.dev>
In-Reply-To: <215583@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583/commits/58bfc885bf1ba5895f163971b1eb5fbcbdc0ff96
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../community-edition/buildGraalvmProduct.nix |  6 +-
 .../graalvm/community-edition/default.nix     | 56 +++----------------
 .../native-image-installable-svm.nix          | 38 +++++++++++++
 3 files changed, 48 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/development/compilers/graalvm/community-edition/native-image-installable-svm.nix

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
index 9a469e04b254..a58b503a0d68 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvmProduct.nix
@@ -8,6 +8,7 @@
 }:
 { product
 , javaVersion
+, extraNativeBuildInputs ? [ ]
 , extraBuildInputs ? [ ]
 , meta ? { }
 , passthru ? { }
@@ -17,7 +18,8 @@ stdenv.mkDerivation (args // {
   pname = "${product}-java${javaVersion}";
 
   nativeBuildInputs = [ perl unzip makeWrapper ]
-    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+    ++ extraNativeBuildInputs;
 
   buildInputs = [
     stdenv.cc.cc.lib # libstdc++.so.6
@@ -45,8 +47,6 @@ stdenv.mkDerivation (args // {
       rm -rf "$out/META-INF"
     }
 
-    mkdir -p "$out"
-
     unpack_jar "$src"
 
     runHook postUnpack
diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index bccbe6f133a4..d933672f72d0 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -13,6 +13,8 @@ let
   sources = javaVersion: builtins.fromJSON (builtins.readFile (./. + "/graalvm${javaVersion}-ce-sources.json"));
 in
 rec {
+  inherit buildGraalvm buildGraalvmProduct;
+
   graalvm11-ce = buildGraalvm rec {
     version = "22.3.0";
     javaVersion = "11";
@@ -21,32 +23,10 @@ rec {
     products = [ native-image-installable-svm-java11 ];
   };
 
-  native-image-installable-svm-java11 = buildGraalvmProduct rec {
-    product = "native-image-installable-svm";
+  native-image-installable-svm-java11 = callPackage ./native-image-installable-svm.nix rec {
     javaVersion = "11";
     version = "22.3.0";
-    src = fetchurl (sources javaVersion).${stdenv.system}.${"${product}|java${javaVersion}|${version}"};
-    postInstall = lib.optionalString stdenv.isLinux ''
-      wrapProgram $out/bin/native-image \
-        --prefix PATH : ${lib.makeBinPath [ gcc ]} \
-        ${lib.concatStringsSep " "
-          (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") [ glibc glibc.static zlib.static ])}
-    '';
-    installCheckPhase = ''
-      echo "Ahead-Of-Time compilation"
-      $out/bin/native-image -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
-      ./helloworld | fgrep 'Hello World'
-
-      ${lib.optionalString stdenv.isLinux ''
-        echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
-        $out/bin/native-image -H:+StaticExecutableWithDynamicLibC HelloWorld
-        ./helloworld | fgrep 'Hello World'
-
-        echo "Ahead-Of-Time compilation with --static"
-        $out/bin/native-image --static HelloWorld
-        ./helloworld | fgrep 'Hello World'
-      ''}
-    '';
+    src = fetchurl (sources javaVersion).${stdenv.system}.${"native-image-installable-svm|java${javaVersion}|${version}"};
   };
 
   graalvm17-ce = buildGraalvm rec {
@@ -54,34 +34,12 @@ rec {
     javaVersion = "17";
     src = fetchurl (sources javaVersion).${stdenv.system}.${"graalvm-ce|java${javaVersion}|${version}"};
     meta.platforms = builtins.attrNames (sources javaVersion);
-    products = [ native-image-installable-svm-java11 ];
+    products = [ native-image-installable-svm-java17 ];
   };
 
-  native-image-installable-svm-java17 = buildGraalvmProduct rec {
-    product = "native-image-installable-svm";
+  native-image-installable-svm-java17 = callPackage ./native-image-installable-svm.nix rec {
     javaVersion = "17";
     version = "22.3.0";
-    src = fetchurl (sources javaVersion).${stdenv.system}.${"${product}|java${javaVersion}|${version}"};
-    postInstall = lib.optionalString stdenv.isLinux ''
-      wrapProgram $out/bin/native-image \
-        --prefix PATH : ${lib.makeBinPath [ gcc ]} \
-        ${lib.concatStringsSep " "
-          (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") [ glibc glibc.static zlib.static ])}
-    '';
-    installCheckPhase = ''
-      echo "Ahead-Of-Time compilation"
-      $out/bin/native-image -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
-      ./helloworld | fgrep 'Hello World'
-
-      ${lib.optionalString stdenv.isLinux ''
-        echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
-        $out/bin/native-image -H:+StaticExecutableWithDynamicLibC HelloWorld
-        ./helloworld | fgrep 'Hello World'
-
-        echo "Ahead-Of-Time compilation with --static"
-        $out/bin/native-image --static HelloWorld
-        ./helloworld | fgrep 'Hello World'
-      ''}
-    '';
+    src = fetchurl (sources javaVersion).${stdenv.system}.${"native-image-installable-svm|java${javaVersion}|${version}"};
   };
 }
diff --git a/pkgs/development/compilers/graalvm/community-edition/native-image-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/native-image-installable-svm.nix
new file mode 100644
index 000000000000..85205c6dbdb7
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/community-edition/native-image-installable-svm.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, graalvmCEPackages
+, gcc
+, glibc
+, javaVersion
+, src
+, version
+, zlib
+}:
+
+graalvmCEPackages.buildGraalvmProduct rec {
+  inherit src javaVersion version;
+  product = "native-image-installable-svm";
+
+  postInstall = lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/native-image \
+      --prefix PATH : ${lib.makeBinPath [ gcc ]} \
+      ${lib.concatStringsSep " "
+        (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") [ glibc glibc.static zlib.static ])}
+  '';
+
+  installCheckPhase = ''
+    echo "Ahead-Of-Time compilation"
+    $out/bin/native-image -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
+    ./helloworld | fgrep 'Hello World'
+
+    ${lib.optionalString stdenv.isLinux ''
+      echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
+      $out/bin/native-image -H:+StaticExecutableWithDynamicLibC HelloWorld
+      ./helloworld | fgrep 'Hello World'
+
+      echo "Ahead-Of-Time compilation with --static"
+      $out/bin/native-image --static HelloWorld
+      ./helloworld | fgrep 'Hello World'
+    ''}
+  '';
+}
