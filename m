From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Sat, 27 Feb 2021 12:36:07 +0000
Message-ID: <114559.patch.eed4e7245b54@nixpkgs.nixlore.dev>
In-Reply-To: <114559@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559/commits/eed4e7245b547e2d46f4c3b6ac2ee6b633d7d07e
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openjfx-sdk` consists with JAR files and .so libraries for JavaFX (OpenJFX)
modules.  This can be used with `adoptopenjdk-bin`, `zulu`, and `graalvm11-ce`
like this:

```
javac --module-path path/to/javafx-sdk/lib/ --add-modules javafx.graphics,javafx.controls,javafx.media,javafx.web JavaSample.java

java --module-path path/to/javafx-sdk/lib/ --add-modules javafx.graphics,javafx.controls,javafx.media,javafx.web JavaSample
```

Existing `openjfx` is renamed to `openjfx-modular-sdk`.

This also enables `openjdk` to run JavaFX apps with `MediaPlayer`.
---
 pkgs/development/compilers/openjdk/11.nix     |   4 +-
 pkgs/development/compilers/openjdk/12.nix     |   4 +-
 pkgs/development/compilers/openjdk/13.nix     |   4 +-
 pkgs/development/compilers/openjdk/14.nix     |   4 +-
 pkgs/development/compilers/openjdk/15.nix     |   4 +-
 pkgs/development/compilers/openjdk/16.nix     |   4 +-
 .../compilers/openjdk/openjfx/11.nix          | 102 ++++++++-----
 .../compilers/openjdk/openjfx/15.nix          | 115 --------------
 .../compilers/openjdk/openjfx/16.nix          | 141 ++++++++++++++++++
 .../add_ffmpeg_to_libgstreamer-lite.patch     |  13 ++
 .../openjdk/openjfx/add_gtk_to_libglass.patch |  14 ++
 .../openjfx/add_gtk_to_libglass_11.patch      |  14 ++
 pkgs/top-level/all-packages.nix               |  23 ++-
 13 files changed, 274 insertions(+), 172 deletions(-)
 delete mode 100644 pkgs/development/compilers/openjdk/openjfx/15.nix
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/16.nix
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/add_ffmpeg_to_libgstreamer-lite.patch
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass.patch
 create mode 100644 pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass_11.patch

diff --git a/pkgs/development/compilers/openjdk/11.nix b/pkgs/development/compilers/openjdk/11.nix
index f9dd7205659e..d223ce3e8017 100644
--- a/pkgs/development/compilers/openjdk/11.nix
+++ b/pkgs/development/compilers/openjdk/11.nix
@@ -4,7 +4,7 @@
 , libXcursor, libXrandr, fontconfig, openjdk11-bootstrap
 , setJavaClassPath
 , headless ? false
-, enableJavaFX ? openjfx.meta.available, openjfx
+, enableJavaFX ? openjfx-modular-sdk.meta.available, openjfx-modular-sdk
 , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
 }:
 
@@ -61,7 +61,7 @@ let
       "--with-stdc++lib=dynamic"
     ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"
       ++ lib.optional headless "--enable-headless-only"
-      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx-modular-sdk}";
 
     separateDebugInfo = true;
 
diff --git a/pkgs/development/compilers/openjdk/12.nix b/pkgs/development/compilers/openjdk/12.nix
index 8c12b5be7f2e..693472b2576c 100644
--- a/pkgs/development/compilers/openjdk/12.nix
+++ b/pkgs/development/compilers/openjdk/12.nix
@@ -4,7 +4,7 @@
 , libXcursor, libXrandr, fontconfig, openjdk11, fetchpatch
 , setJavaClassPath
 , headless ? false
-, enableJavaFX ? openjfx.meta.available, openjfx
+, enableJavaFX ? openjfx-modular-sdk.meta.available, openjfx-modular-sdk
 , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
 }:
 
@@ -71,7 +71,7 @@ let
       "--with-stdc++lib=dynamic"
     ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"
       ++ lib.optional headless "--enable-headless-only"
-      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx-modular-sdk}";
 
     separateDebugInfo = true;
 
diff --git a/pkgs/development/compilers/openjdk/13.nix b/pkgs/development/compilers/openjdk/13.nix
index 7e4d9fc7d693..32c2f3eb14dd 100644
--- a/pkgs/development/compilers/openjdk/13.nix
+++ b/pkgs/development/compilers/openjdk/13.nix
@@ -4,7 +4,7 @@
 , libXcursor, libXrandr, fontconfig, openjdk13-bootstrap, fetchpatch
 , setJavaClassPath
 , headless ? false
-, enableJavaFX ? openjfx.meta.available, openjfx
+, enableJavaFX ? openjfx-modular-sdk.meta.available, openjfx-modular-sdk
 , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
 }:
 
@@ -71,7 +71,7 @@ let
       "--with-stdc++lib=dynamic"
     ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"
       ++ lib.optional headless "--enable-headless-only"
-      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx-modular-sdk}";
 
     separateDebugInfo = true;
 
diff --git a/pkgs/development/compilers/openjdk/14.nix b/pkgs/development/compilers/openjdk/14.nix
index d98d0e9f8ee6..65ed4fb74d32 100644
--- a/pkgs/development/compilers/openjdk/14.nix
+++ b/pkgs/development/compilers/openjdk/14.nix
@@ -4,7 +4,7 @@
 , libXcursor, libXrandr, fontconfig, openjdk14-bootstrap
 , setJavaClassPath
 , headless ? false
-, enableJavaFX ? openjfx.meta.available, openjfx
+, enableJavaFX ? openjfx-modular-sdk.meta.available, openjfx-modular-sdk
 , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
 }:
 
@@ -66,7 +66,7 @@ let
       "--with-stdc++lib=dynamic"
     ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"
       ++ lib.optional headless "--enable-headless-only"
-      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx-modular-sdk}";
 
     separateDebugInfo = true;
 
diff --git a/pkgs/development/compilers/openjdk/15.nix b/pkgs/development/compilers/openjdk/15.nix
index ddd523ad7871..d134d69f3cf9 100644
--- a/pkgs/development/compilers/openjdk/15.nix
+++ b/pkgs/development/compilers/openjdk/15.nix
@@ -4,7 +4,7 @@
 , libXcursor, libXrandr, fontconfig, openjdk15-bootstrap
 , setJavaClassPath
 , headless ? false
-, enableJavaFX ? openjfx.meta.available, openjfx
+, enableJavaFX ? openjfx-modular-sdk.meta.available, openjfx-modular-sdk
 , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
 }:
 
@@ -66,7 +66,7 @@ let
       "--with-stdc++lib=dynamic"
     ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"
       ++ lib.optional headless "--enable-headless-only"
-      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx-modular-sdk}";
 
     separateDebugInfo = true;
 
diff --git a/pkgs/development/compilers/openjdk/16.nix b/pkgs/development/compilers/openjdk/16.nix
index e35369e75c52..d352ba2b9e3b 100644
--- a/pkgs/development/compilers/openjdk/16.nix
+++ b/pkgs/development/compilers/openjdk/16.nix
@@ -4,7 +4,7 @@
 , libXi, libXinerama, libXcursor, libXrandr, fontconfig, openjdk16-bootstrap
 , setJavaClassPath
 , headless ? false
-, enableJavaFX ? openjfx.meta.available, openjfx
+, enableJavaFX ? openjfx-modular-sdk.meta.available, openjfx-modular-sdk
 , enableGnome2 ? true, gtk3, gnome_vfs, glib, GConf
 }:
 
@@ -72,7 +72,7 @@ let
       "--with-stdc++lib=dynamic"
     ] ++ lib.optional stdenv.isx86_64 "--with-jvm-features=zgc"
       ++ lib.optional headless "--enable-headless-only"
-      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";
+      ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx-modular-sdk}";
 
     separateDebugInfo = true;
 
diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
index 8688831cdaac..062b036424a1 100644
--- a/pkgs/development/compilers/openjdk/openjfx/11.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/11.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, writeText, gradleGen, pkg-config, perl, cmake
+{ stdenv, lib, fetchFromGitHub, writeText, gradleGen, pkg-config, perl, cmake
 , gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsaLib, ffmpeg_3, python, ruby
 , openjdk11-bootstrap }:
 
@@ -14,9 +14,11 @@ let
   makePackage = args: stdenv.mkDerivation ({
     version = "${major}${update}-${build}";
 
-    src = fetchurl {
-      url = "https://hg.openjdk.java.net/openjfx/${major}/rt/archive/${repover}.tar.gz";
-      sha256 = "1h7qsylr7rnwnbimqjyn3whszp9kv4h3gpicsrb3mradxc9yv194";
+    src = fetchFromGitHub {
+      owner = "openjdk";
+      repo = "jfx${major}u";
+      rev = repover;
+      sha256 = "1dr19k0f47gw6fy4xyv61p9ksaqxlir4jfw0gkjlqx36bmvs45p1";
     };
 
     buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsaLib ffmpeg_3 ];
@@ -67,47 +69,73 @@ let
     }.${stdenv.system} or (throw "Unsupported platform");
   };
 
-in makePackage {
-  pname = "openjfx-modular-sdk";
+  common = args: makePackage ({
+    patches = [
+      # libglass.so tries to load GTK to see it is available, so we must add GTK
+      # to the RUNPATH of the libglass.so.
+      ./add_gtk_to_libglass_11.patch
+      # libstreamer-lite.so loads FFmpeg at runtime, so we must add FFmpeg to the
+      # RUNPATH of the libstreamer-lite.so.
+      ./add_ffmpeg_to_libgstreamer-lite.patch
+    ];
+
+    gradleProperties = ''
+      COMPILE_MEDIA = true
+      COMPILE_WEBKIT = true
+    '';
 
-  gradleProperties = ''
-    COMPILE_MEDIA = true
-    COMPILE_WEBKIT = true
-  '';
+    preBuild = ''
+      swtJar="$(find ${deps} -name org.eclipse.swt\*.jar)"
+      substituteInPlace build.gradle \
+        --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
+        --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
+    '';
 
-  preBuild = ''
-    swtJar="$(find ${deps} -name org.eclipse.swt\*.jar)"
-    substituteInPlace build.gradle \
-      --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
-      --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
-  '';
+    stripDebugList = [ "." ];
 
-  installPhase = ''
-    cp -r build/modular-sdk $out
-  '';
+    postFixup = ''
+      # Remove references to bootstrap.
+      find "$out" -name \*.so | while read lib; do
+        new_refs="$(patchelf --print-rpath "$lib" | sed -E 's,:?${openjdk11-bootstrap}[^:]*,,')"
+        patchelf --set-rpath "$new_refs" "$lib"
+      done
+    '';
 
-  # glib-2.62 deprecations
-  NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS";
+    disallowedReferences = [ openjdk11-bootstrap ];
+  } // args);
 
-  stripDebugList = [ "." ];
+in {
+  modular-sdk = common {
+    pname = "openjfx-modular-sdk";
 
-  postFixup = ''
-    # Remove references to bootstrap.
-    find "$out" -name \*.so | while read lib; do
-      new_refs="$(patchelf --print-rpath "$lib" | sed -E 's,:?${openjdk11-bootstrap}[^:]*,,')"
-      patchelf --set-rpath "$new_refs" "$lib"
-    done
-  '';
+    installPhase = ''
+      cp -r build/modular-sdk $out
+    '';
 
-  disallowedReferences = [ openjdk11-bootstrap ];
+    passthru.deps = deps;
 
-  passthru.deps = deps;
+    meta = with lib; {
+      homepage = "http://openjdk.java.net/projects/openjfx/";
+      license = licenses.gpl2;
+      description = "The next-generation Java client toolkit; unpacked SDK";
+      maintainers = with maintainers; [ abbradar ];
+      platforms = [ "i686-linux" "x86_64-linux" ];
+    };
+  };
+
+  sdk = common {
+    pname = "openjfx-sdk";
+
+    installPhase = ''
+      cp -r build/sdk $out
+    '';
 
-  meta = with lib; {
-    homepage = "http://openjdk.java.net/projects/openjfx/";
-    license = licenses.gpl2;
-    description = "The next-generation Java client toolkit";
-    maintainers = with maintainers; [ abbradar ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    meta = with lib; {
+      homepage = "http://openjdk.java.net/projects/openjfx/";
+      license = licenses.gpl2;
+      description = "The next-generation Java client toolkit; packed SDK";
+      maintainers = with maintainers; [ abbradar ];
+      platforms = [ "i686-linux" "x86_64-linux" ];
+    };
   };
 }
diff --git a/pkgs/development/compilers/openjdk/openjfx/15.nix b/pkgs/development/compilers/openjdk/openjfx/15.nix
deleted file mode 100644
index 655b29f6535d..000000000000
--- a/pkgs/development/compilers/openjdk/openjfx/15.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, writeText, openjdk11_headless, gradleGen
-, pkg-config, perl, cmake, gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsaLib
-, ffmpeg, python3, ruby }:
-
-let
-  major = "15";
-  update = ".0.1";
-  build = "+1";
-  repover = "${major}${update}${build}";
-  gradle_ = (gradleGen.override {
-    java = openjdk11_headless;
-  }).gradle_5_6;
-
-  makePackage = args: stdenv.mkDerivation ({
-    version = "${major}${update}${build}";
-
-    src = fetchFromGitHub {
-      owner = "openjdk";
-      repo = "jfx";
-      rev = repover;
-      sha256 = "019glq8rhn6amy3n5jc17vi2wpf1pxpmmywvyz1ga8n09w7xscq1";
-    };
-
-    buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsaLib ffmpeg ];
-    nativeBuildInputs = [ gradle_ perl pkg-config cmake gperf python3 ruby ];
-
-    dontUseCmakeConfigure = true;
-
-    config = writeText "gradle.properties" (''
-      CONF = Release
-      JDK_HOME = ${openjdk11_headless.home}
-    '' + args.gradleProperties or "");
-
-    #avoids errors about deprecation of GTypeDebugFlags, GTimeVal, etc.
-    NIX_CFLAGS_COMPILE = [ "-DGLIB_DISABLE_DEPRECATION_WARNINGS" ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      export GRADLE_USER_HOME=$(mktemp -d)
-      ln -s $config gradle.properties
-      export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
-      gradle --no-daemon $gradleFlags sdk
-
-      runHook postBuild
-    '';
-  } // args);
-
-  # Fake build to pre-download deps into fixed-output derivation.
-  # We run nearly full build because I see no other way to download everything that's needed.
-  # Anyone who knows a better way?
-  deps = makePackage {
-    pname = "openjfx-deps";
-
-    # perl code mavenizes pathes (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
-    installPhase = ''
-      find $GRADLE_USER_HOME -type f -regex '.*/modules.*\.\(jar\|pom\)' \
-        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
-        | sh
-      rm -rf $out/tmp
-    '';
-
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    # Downloaded AWT jars differ by platform.
-    outputHash = {
-      x86_64-linux = "0hmyr5nnjgwyw3fcwqf0crqg9lny27jfirycg3xmkzbcrwqd6qkw";
-      i686-linux = "0hx69p2z96p7jbyq4r20jykkb8gx6r8q2cj7m30pldlsw3650bqx";
-    }.${stdenv.system} or (throw "Unsupported platform");
-  };
-
-in makePackage {
-  pname = "openjfx-modular-sdk";
-
-  gradleProperties = ''
-    COMPILE_MEDIA = true
-    COMPILE_WEBKIT = true
-  '';
-
-  preBuild = ''
-    swtJar="$(find ${deps} -name org.eclipse.swt\*.jar)"
-    substituteInPlace build.gradle \
-      --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
-      --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
-  '';
-
-  installPhase = ''
-    cp -r build/modular-sdk $out
-  '';
-
-  # glib-2.62 deprecations
-  NIX_CFLAGS_COMPILE = "-DGLIB_DISABLE_DEPRECATION_WARNINGS";
-
-  stripDebugList = [ "." ];
-
-  postFixup = ''
-    # Remove references to bootstrap.
-    find "$out" -name \*.so | while read lib; do
-      new_refs="$(patchelf --print-rpath "$lib" | sed -E 's,:?${lib.escape ["+"] openjdk11_headless.outPath}[^:]*,,')"
-      patchelf --set-rpath "$new_refs" "$lib"
-    done
-  '';
-
-  disallowedReferences = [ openjdk11_headless ];
-
-  passthru.deps = deps;
-
-  meta = with lib; {
-    homepage = "http://openjdk.java.net/projects/openjfx/";
-    license = licenses.gpl2;
-    description = "The next-generation Java client toolkit";
-    maintainers = with maintainers; [ abbradar ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/development/compilers/openjdk/openjfx/16.nix b/pkgs/development/compilers/openjdk/openjfx/16.nix
new file mode 100644
index 000000000000..09903c40fbf4
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/16.nix
@@ -0,0 +1,141 @@
+{ stdenv, lib, fetchFromGitHub, writeText, openjdk11_headless, gradleGen
+, pkg-config, perl, cmake, gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsaLib
+, ffmpeg, python3, ruby }:
+
+let
+  major = "16";
+  update = "";
+  build = "8";
+  repover = "${major}${update}+${build}";
+  gradle_ = (gradleGen.override {
+    java = openjdk11_headless;
+  }).gradle_5_6;
+
+  makePackage = args: stdenv.mkDerivation ({
+    version = "${major}${update}${build}";
+
+    src = fetchFromGitHub {
+      owner = "openjdk";
+      repo = "jfx";
+      rev = repover;
+      sha256 = "15v3xwm8sw9g1cjja0zv49s3fyy6mg0d1gr92b648l4a0qxgmfzb";
+    };
+
+    buildInputs = [ gtk2 gtk3 libXtst libXxf86vm glib alsaLib ffmpeg ];
+    nativeBuildInputs = [ gradle_ perl pkg-config cmake gperf python3 ruby ];
+
+    dontUseCmakeConfigure = true;
+
+    config = writeText "gradle.properties" (''
+      CONF = Release
+      JDK_HOME = ${openjdk11_headless.home}
+    '' + args.gradleProperties or "");
+
+    #avoids errors about deprecation of GTypeDebugFlags, GTimeVal, etc.
+    NIX_CFLAGS_COMPILE = [ "-DGLIB_DISABLE_DEPRECATION_WARNINGS" ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      export GRADLE_USER_HOME=$(mktemp -d)
+      ln -s $config gradle.properties
+      export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
+      gradle --no-daemon $gradleFlags sdk
+
+      runHook postBuild
+    '';
+  } // args);
+
+  # Fake build to pre-download deps into fixed-output derivation.
+  # We run nearly full build because I see no other way to download everything that's needed.
+  # Anyone who knows a better way?
+  deps = makePackage {
+    pname = "openjfx-deps";
+
+    # perl code mavenizes pathes (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
+    installPhase = ''
+      find $GRADLE_USER_HOME -type f -regex '.*/modules.*\.\(jar\|pom\)' \
+        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
+        | sh
+      rm -rf $out/tmp
+    '';
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    # Downloaded AWT jars differ by platform.
+    outputHash = {
+      x86_64-linux = "0hmyr5nnjgwyw3fcwqf0crqg9lny27jfirycg3xmkzbcrwqd6qkw";
+      i686-linux = "0hx69p2z96p7jbyq4r20jykkb8gx6r8q2cj7m30pldlsw3650bqx";
+    }.${stdenv.system} or (throw "Unsupported platform");
+  };
+
+  common = args: makePackage ({
+    patches = [
+      # libglass.so tries to load GTK to see it is available, so we must add GTK
+      # to the RUNPATH of the libglass.so.
+      ./add_gtk_to_libglass.patch
+      # libstreamer-lite.so loads FFmpeg at runtime, so we must add FFmpeg to the
+      # RUNPATH of the libstreamer-lite.so.
+      ./add_ffmpeg_to_libgstreamer-lite.patch
+    ];
+
+    gradleProperties = ''
+      COMPILE_MEDIA = true
+      COMPILE_WEBKIT = true
+    '';
+
+    preBuild = ''
+      swtJar="$(find ${deps} -name org.eclipse.swt\*.jar)"
+      substituteInPlace build.gradle \
+        --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
+        --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
+    '';
+
+    stripDebugList = [ "." ];
+
+    postFixup = ''
+      # Remove references to bootstrap.
+      find "$out" -name \*.so | while read lib; do
+        new_refs="$(patchelf --print-rpath "$lib" | sed -E 's,:?${lib.escape ["+"] openjdk11_headless.outPath}[^:]*,,')"
+        patchelf --set-rpath "$new_refs" "$lib"
+      done
+    '';
+
+    disallowedReferences = [ openjdk11_headless ];
+  } // args);
+
+in {
+  modular-sdk = common {
+    pname = "openjfx-modular-sdk";
+
+    installPhase = ''
+      cp -r build/modular-sdk $out
+    '';
+
+    passthru.deps = deps;
+
+    meta = with lib; {
+      homepage = "http://openjdk.java.net/projects/openjfx/";
+      license = licenses.gpl2;
+      description = "The next-generation Java client toolkit; unpacked SDK";
+      maintainers = with maintainers; [ abbradar ];
+      platforms = [ "i686-linux" "x86_64-linux" ];
+    };
+  };
+
+  sdk = common {
+    pname = "openjfx-sdk";
+
+    installPhase = ''
+      cp -r build/sdk $out
+    '';
+
+    meta = with lib; {
+      homepage = "http://openjdk.java.net/projects/openjfx/";
+      license = licenses.gpl2;
+      description = "The next-generation Java client toolkit; packed SDK";
+      maintainers = with maintainers; [ abbradar ];
+      platforms = [ "i686-linux" "x86_64-linux" ];
+    };
+  };
+}
diff --git a/pkgs/development/compilers/openjdk/openjfx/add_ffmpeg_to_libgstreamer-lite.patch b/pkgs/development/compilers/openjdk/openjfx/add_ffmpeg_to_libgstreamer-lite.patch
new file mode 100644
index 000000000000..1bc30a224dac
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/add_ffmpeg_to_libgstreamer-lite.patch
@@ -0,0 +1,13 @@
+--- jfx/modules/javafx.media/src/main/native/gstreamer/projects/linux/gstreamer-lite/Makefile	2021-02-23 15:16:56.445630283 +0900
++++ jfx/modules/javafx.media/src/main/native/gstreamer/projects/linux/gstreamer-lite/Makefile.new	2021-02-23 20:01:34.798745570 +0900
+@@ -73,8 +73,8 @@
+            -I$(SRCBASE_DIR)/gst-plugins-good/gst/isomp4   \
+            -I$(SRCBASE_DIR)/gst-plugins-bad/gst-libs
+ 
+-PACKAGES_INCLUDES := $(shell pkg-config --cflags alsa glib-2.0)
+-PACKAGES_LIBS := $(shell pkg-config --libs alsa glib-2.0 gobject-2.0 gmodule-2.0 gthread-2.0)
++PACKAGES_INCLUDES := $(shell pkg-config --cflags alsa glib-2.0 libavcodec libavformat)
++PACKAGES_LIBS := $(shell pkg-config --libs alsa glib-2.0 gobject-2.0 gmodule-2.0 gthread-2.0 libavcodec libavformat)
+ 
+ LDFLAGS = -L$(BUILD_DIR) -lm $(PACKAGES_LIBS) \
+           -z relro \
diff --git a/pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass.patch b/pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass.patch
new file mode 100644
index 000000000000..64b45ff24204
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass.patch
@@ -0,0 +1,14 @@
+--- a/buildSrc/linux.gradle
++++ b/buildSrc/linux.gradle
+@@ -225,9 +225,9 @@
+ LINUX.glass.glass = [:]
+ LINUX.glass.glass.nativeSource = ft_gtk_launcher.getFiles()
+ LINUX.glass.glass.compiler = compiler
+-LINUX.glass.glass.ccFlags = [cppFlags, "-Werror"].flatten()
++LINUX.glass.glass.ccFlags = [cppFlags, "-Werror", gtk3CCFlags].flatten()
+ LINUX.glass.glass.linker = linker
+-LINUX.glass.glass.linkFlags = IS_STATIC_BUILD? linkFlags : [linkFlags, "-lX11", "-ldl"].flatten()
++LINUX.glass.glass.linkFlags = IS_STATIC_BUILD? linkFlags : [linkFlags, "-lX11", "-ldl", gtk3LinkFlags].flatten()
+ LINUX.glass.glass.lib = "glass"
+ 
+ LINUX.glass.glassgtk2 = [:]
diff --git a/pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass_11.patch b/pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass_11.patch
new file mode 100644
index 000000000000..7ccda02ea1a6
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/openjfx/add_gtk_to_libglass_11.patch
@@ -0,0 +1,14 @@
+--- a/buildSrc/linux.gradle
++++ b/buildSrc/linux.gradle
+@@ -225,9 +225,9 @@
+ LINUX.glass.glass = [:]
+ LINUX.glass.glass.nativeSource = ft_gtk_launcher.getFiles()
+ LINUX.glass.glass.compiler = compiler
+-LINUX.glass.glass.ccFlags = [ccFlags, gtk2CCFlags,  "-Werror"].flatten()
++LINUX.glass.glass.ccFlags = [ccFlags, gtk3CCFlags,  "-Werror"].flatten()
+ LINUX.glass.glass.linker = linker
+-LINUX.glass.glass.linkFlags = [linkFlags, "-lX11", "-ldl" ].flatten()
++LINUX.glass.glass.linkFlags = [linkFlags, "-lX11", "-ldl", gtk3LinkFlags ].flatten()
+ LINUX.glass.glass.lib = "glass"
+ 
+ LINUX.glass.glassgtk2 = [:]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e45bd83e3ee9..554199485751 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10765,9 +10765,16 @@ in
 
   hugs = callPackage ../development/interpreters/hugs { };
 
-  openjfx11 = callPackage ../development/compilers/openjdk/openjfx/11.nix { };
+  openjfx11-packages = callPackages ../development/compilers/openjdk/openjfx/11.nix {};
+  openjfx11-modular-sdk = openjfx11-packages.modular-sdk;
+  openjfx11-sdk = openjfx11-packages.sdk;
 
-  openjfx15 = callPackage ../development/compilers/openjdk/openjfx/15.nix { };
+  openjfx16-packages = callPackages ../development/compilers/openjdk/openjfx/16.nix {};
+  openjfx16-modular-sdk = openjfx16-packages.modular-sdk;
+  openjfx16-sdk = openjfx16-packages.sdk;
+
+  openjfx-modular-sdk = openjfx11-modular-sdk;
+  openjfx-sdk = openjfx11-sdk;
 
   openjdk8-bootstrap =
     if adoptopenjdk-hotspot-bin-8.meta.available then
@@ -10807,7 +10814,7 @@ in
       callPackage ../development/compilers/openjdk/darwin/11.nix { }
     else
       callPackage ../development/compilers/openjdk/11.nix {
-        openjfx = openjfx11;
+        openjfx-modular-sdk = openjfx11-modular-sdk;
         inherit (gnome2) GConf gnome_vfs;
       };
 
@@ -10823,23 +10830,23 @@ in
     else
       /* adoptopenjdk not available for i686, so fall back to our old builds of 12, 13, & 14 for bootstrapping */
       callPackage ../development/compilers/openjdk/15.nix {
-        openjfx = openjfx11; /* need this despite next line :-( */
+        openjfx-modular-sdk = openjfx11-modular-sdk; /* need this despite next line :-( */
         enableJavaFX = false;
         headless = true;
         inherit (gnome2) GConf gnome_vfs;
         openjdk15-bootstrap = callPackage ../development/compilers/openjdk/14.nix {
-          openjfx = openjfx11; /* need this despite next line :-( */
+          openjfx-modular-sdk = openjfx11-modular-sdk; /* need this despite next line :-( */
           enableJavaFX = false;
           headless = true;
           inherit (gnome2) GConf gnome_vfs;
           openjdk14-bootstrap = callPackage ../development/compilers/openjdk/13.nix {
-            openjfx = openjfx11; /* need this despite next line :-( */
+            openjfx-modular-sdk = openjfx11-modular-sdk; /* need this despite next line :-( */
             enableJavaFX = false;
             headless = true;
             inherit (gnome2) GConf gnome_vfs;
             openjdk13-bootstrap = callPackage ../development/compilers/openjdk/12.nix {
               stdenv = gcc8Stdenv; /* build segfaults with gcc9 or newer, so use gcc8 like Debian does */
-              openjfx = openjfx11; /* need this despite next line :-( */
+              openjfx-modular-sdk = openjfx11-modular-sdk; /* need this despite next line :-( */
               enableJavaFX = false;
               headless = true;
               inherit (gnome2) GConf gnome_vfs;
@@ -10857,7 +10864,7 @@ in
       callPackage ../development/compilers/openjdk/darwin { }
     else
       callPackage ../development/compilers/openjdk/16.nix {
-        openjfx = openjfx15;
+        openjfx-modular-sdk = openjfx16-modular-sdk;
         inherit (gnome2) GConf gnome_vfs;
       };
 
