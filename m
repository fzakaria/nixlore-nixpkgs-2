From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm-oracle: init at 21
Date: Sat, 07 Oct 2023 21:58:15 +0000
Message-ID: <259639.patch.cd3fc528ac49@nixpkgs.nixlore.dev>
In-Reply-To: <259639@nixpkgs.nixlore.dev>
References: <259639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259639/commits/cd3fc528ac49483d63c6484bd3bfd772dc7145e3
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/buildGraalvm.nix        | 223 ++++++++++++++++++
 .../community-edition/buildGraalvm.nix        | 223 ------------------
 .../graalvm/community-edition/default.nix     |   2 -
 .../community-edition/graalvm-ce/default.nix  |   4 +-
 .../development/compilers/graalvm/default.nix |  11 +
 .../compilers/graalvm/oracle/default.nix      |  14 ++
 .../compilers/graalvm/oracle/hashes.nix       |  21 ++
 pkgs/top-level/all-packages.nix               |   3 +
 8 files changed, 274 insertions(+), 227 deletions(-)
 create mode 100644 pkgs/development/compilers/graalvm/buildGraalvm.nix
 delete mode 100644 pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
 create mode 100644 pkgs/development/compilers/graalvm/default.nix
 create mode 100644 pkgs/development/compilers/graalvm/oracle/default.nix
 create mode 100644 pkgs/development/compilers/graalvm/oracle/hashes.nix

diff --git a/pkgs/development/compilers/graalvm/buildGraalvm.nix b/pkgs/development/compilers/graalvm/buildGraalvm.nix
new file mode 100644
index 000000000000..7d62411f5740
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/buildGraalvm.nix
@@ -0,0 +1,223 @@
+{ lib
+, stdenv
+, alsa-lib
+, autoPatchelfHook
+, cairo
+, cups
+, darwin
+, fontconfig
+, glib
+, glibc
+, gtk3
+, makeWrapper
+, musl
+, runCommandCC
+, setJavaClassPath
+, unzip
+, xorg
+, zlib
+  # extra params
+, extraCLibs ? [ ]
+, gtkSupport ? stdenv.isLinux
+, useMusl ? false
+, ...
+} @ args:
+
+assert useMusl -> stdenv.isLinux;
+let
+  extraArgs = builtins.removeAttrs args [
+    "lib"
+    "stdenv"
+    "alsa-lib"
+    "autoPatchelfHook"
+    "cairo"
+    "cups"
+    "darwin"
+    "fontconfig"
+    "glib"
+    "glibc"
+    "gtk3"
+    "makeWrapper"
+    "musl"
+    "runCommandCC"
+    "setJavaClassPath"
+    "unzip"
+    "xorg"
+    "zlib"
+    "extraCLibs"
+    "gtkSupport"
+    "useMusl"
+    "passthru"
+    "meta"
+  ];
+
+  cLibs = lib.optionals stdenv.isLinux (
+    [ glibc zlib.static ]
+    ++ lib.optionals (!useMusl) [ glibc.static ]
+    ++ lib.optionals useMusl [ musl ]
+    ++ extraCLibs
+  );
+
+  # GraalVM 21.3.0+ expects musl-gcc as <system>-musl-gcc
+  musl-gcc = (runCommandCC "musl-gcc" { } ''
+    mkdir -p $out/bin
+    ln -s ${lib.getDev musl}/bin/musl-gcc $out/bin/${stdenv.hostPlatform.system}-musl-gcc
+  '');
+  # GraalVM 23.0.0+ (i.e.: JDK 21.0.0+) clean-up the environment inside darwin
+  # So we need to re-added some env vars to make everything work correctly again
+  darwin-cc = (runCommandCC "darwin-cc"
+    {
+      nativeBuildInputs = [ makeWrapper ];
+      buildInputs = [ darwin.apple_sdk.frameworks.Foundation zlib ];
+    } ''
+    makeWrapper ${stdenv.cc}/bin/cc $out/bin/cc \
+      --prefix NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt} : "$NIX_CFLAGS_COMPILE" \
+      --prefix NIX_LDFLAGS_${stdenv.cc.suffixSalt} : "$NIX_LDFLAGS"
+  '');
+  binPath = lib.makeBinPath (
+    lib.optionals stdenv.isDarwin [ darwin-cc ]
+    ++ lib.optionals useMusl [ musl-gcc ]
+    ++ [ stdenv.cc ]
+  );
+
+  runtimeLibraryPath = lib.makeLibraryPath
+    ([ cups ] ++ lib.optionals gtkSupport [ cairo glib gtk3 ]);
+
+  graalvm-ce = stdenv.mkDerivation ({
+    pname = "graalvm-ce";
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      mkdir -p "$out"
+
+      # The tarball on Linux has the following directory structure:
+      #
+      #   graalvm-ce-java11-20.3.0/*
+      #
+      # while on Darwin it looks like this:
+      #
+      #   graalvm-ce-java11-20.3.0/Contents/Home/*
+      #
+      # We therefor use --strip-components=1 vs 3 depending on the platform.
+      tar xf "$src" -C "$out" --strip-components=${
+        if stdenv.isLinux then "1" else "3"
+      }
+
+      # Sanity check
+      if [ ! -d "$out/bin" ]; then
+        echo "The `bin` is directory missing after extracting the graalvm"
+        echo "tarball, please compare the directory structure of the"
+        echo "tarball with what happens in the unpackPhase (in particular"
+        echo "with regards to the `--strip-components` flag)."
+        exit 1
+      fi
+
+      runHook postUnpack
+    '';
+
+    dontStrip = true;
+
+    nativeBuildInputs = [ unzip makeWrapper ]
+      ++ lib.optional stdenv.isLinux autoPatchelfHook;
+
+    propagatedBuildInputs = [ setJavaClassPath zlib ]
+      ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Foundation;
+
+    buildInputs = lib.optionals stdenv.isLinux [
+      alsa-lib # libasound.so wanted by lib/libjsound.so
+      fontconfig
+      stdenv.cc.cc.lib # libstdc++.so.6
+      xorg.libX11
+      xorg.libXext
+      xorg.libXi
+      xorg.libXrender
+      xorg.libXtst
+    ];
+
+    postInstall = ''
+      # jni.h expects jni_md.h to be in the header search path.
+      ln -sf $out/include/linux/*_md.h $out/include/
+
+      # copy-paste openjdk's preFixup
+      # Set JAVA_HOME automatically.
+      mkdir -p $out/nix-support
+      cat > $out/nix-support/setup-hook << EOF
+      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+      EOF
+
+      wrapProgram $out/bin/native-image \
+        --prefix PATH : ${binPath} \
+        ${toString (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") cLibs)}
+    '';
+
+    preFixup = lib.optionalString (stdenv.isLinux) ''
+      for bin in $(find "$out/bin" -executable -type f); do
+        wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+      done
+    '';
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      ${# broken in darwin
+      lib.optionalString stdenv.isLinux ''
+        echo "Testing Jshell"
+        echo '1 + 1' | $out/bin/jshell
+      ''}
+
+      echo ${lib.escapeShellArg ''
+        public class HelloWorld {
+          public static void main(String[] args) {
+            System.out.println("Hello World");
+          }
+        }
+      ''} > HelloWorld.java
+      $out/bin/javac HelloWorld.java
+
+      # run on JVM with Graal Compiler
+      echo "Testing GraalVM"
+      $out/bin/java -XX:+UnlockExperimentalVMOptions -XX:+EnableJVMCI -XX:+UseJVMCICompiler HelloWorld | fgrep 'Hello World'
+
+      echo "Ahead-Of-Time compilation"
+      $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
+      ./helloworld | fgrep 'Hello World'
+
+      ${# --static is only available in Linux
+      lib.optionalString (stdenv.isLinux && !useMusl) ''
+        echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
+        $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:+StaticExecutableWithDynamicLibC HelloWorld
+        ./helloworld | fgrep 'Hello World'
+
+        echo "Ahead-Of-Time compilation with --static"
+        $out/bin/native-image --static HelloWorld
+        ./helloworld | fgrep 'Hello World'
+      ''}
+
+      ${# --static is only available in Linux
+      lib.optionalString (stdenv.isLinux && useMusl) ''
+        echo "Ahead-Of-Time compilation with --static and --libc=musl"
+        $out/bin/native-image --static HelloWorld --libc=musl
+        ./helloworld | fgrep 'Hello World'
+      ''}
+
+      runHook postInstallCheck
+    '';
+
+    passthru = {
+      home = graalvm-ce;
+      updateScript = [ ./update.sh "graalvm-ce" ];
+    } // (args.passhtru or { });
+
+    meta = with lib; ({
+      homepage = "https://www.graalvm.org/";
+      description = "High-Performance Polyglot VM";
+      license = with licenses; [ upl gpl2Classpath bsd3 ];
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      mainProgram = "java";
+      maintainers = with maintainers; teams.graalvm-ce.members ++ [ ];
+    } // (args.meta or { }));
+  } // extraArgs);
+in
+graalvm-ce
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
deleted file mode 100644
index 7d62411f5740..000000000000
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ /dev/null
@@ -1,223 +0,0 @@
-{ lib
-, stdenv
-, alsa-lib
-, autoPatchelfHook
-, cairo
-, cups
-, darwin
-, fontconfig
-, glib
-, glibc
-, gtk3
-, makeWrapper
-, musl
-, runCommandCC
-, setJavaClassPath
-, unzip
-, xorg
-, zlib
-  # extra params
-, extraCLibs ? [ ]
-, gtkSupport ? stdenv.isLinux
-, useMusl ? false
-, ...
-} @ args:
-
-assert useMusl -> stdenv.isLinux;
-let
-  extraArgs = builtins.removeAttrs args [
-    "lib"
-    "stdenv"
-    "alsa-lib"
-    "autoPatchelfHook"
-    "cairo"
-    "cups"
-    "darwin"
-    "fontconfig"
-    "glib"
-    "glibc"
-    "gtk3"
-    "makeWrapper"
-    "musl"
-    "runCommandCC"
-    "setJavaClassPath"
-    "unzip"
-    "xorg"
-    "zlib"
-    "extraCLibs"
-    "gtkSupport"
-    "useMusl"
-    "passthru"
-    "meta"
-  ];
-
-  cLibs = lib.optionals stdenv.isLinux (
-    [ glibc zlib.static ]
-    ++ lib.optionals (!useMusl) [ glibc.static ]
-    ++ lib.optionals useMusl [ musl ]
-    ++ extraCLibs
-  );
-
-  # GraalVM 21.3.0+ expects musl-gcc as <system>-musl-gcc
-  musl-gcc = (runCommandCC "musl-gcc" { } ''
-    mkdir -p $out/bin
-    ln -s ${lib.getDev musl}/bin/musl-gcc $out/bin/${stdenv.hostPlatform.system}-musl-gcc
-  '');
-  # GraalVM 23.0.0+ (i.e.: JDK 21.0.0+) clean-up the environment inside darwin
-  # So we need to re-added some env vars to make everything work correctly again
-  darwin-cc = (runCommandCC "darwin-cc"
-    {
-      nativeBuildInputs = [ makeWrapper ];
-      buildInputs = [ darwin.apple_sdk.frameworks.Foundation zlib ];
-    } ''
-    makeWrapper ${stdenv.cc}/bin/cc $out/bin/cc \
-      --prefix NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt} : "$NIX_CFLAGS_COMPILE" \
-      --prefix NIX_LDFLAGS_${stdenv.cc.suffixSalt} : "$NIX_LDFLAGS"
-  '');
-  binPath = lib.makeBinPath (
-    lib.optionals stdenv.isDarwin [ darwin-cc ]
-    ++ lib.optionals useMusl [ musl-gcc ]
-    ++ [ stdenv.cc ]
-  );
-
-  runtimeLibraryPath = lib.makeLibraryPath
-    ([ cups ] ++ lib.optionals gtkSupport [ cairo glib gtk3 ]);
-
-  graalvm-ce = stdenv.mkDerivation ({
-    pname = "graalvm-ce";
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      mkdir -p "$out"
-
-      # The tarball on Linux has the following directory structure:
-      #
-      #   graalvm-ce-java11-20.3.0/*
-      #
-      # while on Darwin it looks like this:
-      #
-      #   graalvm-ce-java11-20.3.0/Contents/Home/*
-      #
-      # We therefor use --strip-components=1 vs 3 depending on the platform.
-      tar xf "$src" -C "$out" --strip-components=${
-        if stdenv.isLinux then "1" else "3"
-      }
-
-      # Sanity check
-      if [ ! -d "$out/bin" ]; then
-        echo "The `bin` is directory missing after extracting the graalvm"
-        echo "tarball, please compare the directory structure of the"
-        echo "tarball with what happens in the unpackPhase (in particular"
-        echo "with regards to the `--strip-components` flag)."
-        exit 1
-      fi
-
-      runHook postUnpack
-    '';
-
-    dontStrip = true;
-
-    nativeBuildInputs = [ unzip makeWrapper ]
-      ++ lib.optional stdenv.isLinux autoPatchelfHook;
-
-    propagatedBuildInputs = [ setJavaClassPath zlib ]
-      ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Foundation;
-
-    buildInputs = lib.optionals stdenv.isLinux [
-      alsa-lib # libasound.so wanted by lib/libjsound.so
-      fontconfig
-      stdenv.cc.cc.lib # libstdc++.so.6
-      xorg.libX11
-      xorg.libXext
-      xorg.libXi
-      xorg.libXrender
-      xorg.libXtst
-    ];
-
-    postInstall = ''
-      # jni.h expects jni_md.h to be in the header search path.
-      ln -sf $out/include/linux/*_md.h $out/include/
-
-      # copy-paste openjdk's preFixup
-      # Set JAVA_HOME automatically.
-      mkdir -p $out/nix-support
-      cat > $out/nix-support/setup-hook << EOF
-      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
-      EOF
-
-      wrapProgram $out/bin/native-image \
-        --prefix PATH : ${binPath} \
-        ${toString (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") cLibs)}
-    '';
-
-    preFixup = lib.optionalString (stdenv.isLinux) ''
-      for bin in $(find "$out/bin" -executable -type f); do
-        wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
-      done
-    '';
-
-    doInstallCheck = true;
-    installCheckPhase = ''
-      runHook preInstallCheck
-
-      ${# broken in darwin
-      lib.optionalString stdenv.isLinux ''
-        echo "Testing Jshell"
-        echo '1 + 1' | $out/bin/jshell
-      ''}
-
-      echo ${lib.escapeShellArg ''
-        public class HelloWorld {
-          public static void main(String[] args) {
-            System.out.println("Hello World");
-          }
-        }
-      ''} > HelloWorld.java
-      $out/bin/javac HelloWorld.java
-
-      # run on JVM with Graal Compiler
-      echo "Testing GraalVM"
-      $out/bin/java -XX:+UnlockExperimentalVMOptions -XX:+EnableJVMCI -XX:+UseJVMCICompiler HelloWorld | fgrep 'Hello World'
-
-      echo "Ahead-Of-Time compilation"
-      $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
-      ./helloworld | fgrep 'Hello World'
-
-      ${# --static is only available in Linux
-      lib.optionalString (stdenv.isLinux && !useMusl) ''
-        echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
-        $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:+StaticExecutableWithDynamicLibC HelloWorld
-        ./helloworld | fgrep 'Hello World'
-
-        echo "Ahead-Of-Time compilation with --static"
-        $out/bin/native-image --static HelloWorld
-        ./helloworld | fgrep 'Hello World'
-      ''}
-
-      ${# --static is only available in Linux
-      lib.optionalString (stdenv.isLinux && useMusl) ''
-        echo "Ahead-Of-Time compilation with --static and --libc=musl"
-        $out/bin/native-image --static HelloWorld --libc=musl
-        ./helloworld | fgrep 'Hello World'
-      ''}
-
-      runHook postInstallCheck
-    '';
-
-    passthru = {
-      home = graalvm-ce;
-      updateScript = [ ./update.sh "graalvm-ce" ];
-    } // (args.passhtru or { });
-
-    meta = with lib; ({
-      homepage = "https://www.graalvm.org/";
-      description = "High-Performance Polyglot VM";
-      license = with licenses; [ upl gpl2Classpath bsd3 ];
-      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-      mainProgram = "java";
-      maintainers = with maintainers; teams.graalvm-ce.members ++ [ ];
-    } // (args.meta or { }));
-  } // extraArgs);
-in
-graalvm-ce
diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index a29a81783c9c..9277e7c7f005 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -5,8 +5,6 @@
 }:
 
 {
-  buildGraalvm = callPackage ./buildGraalvm.nix;
-
   buildGraalvmProduct = callPackage ./buildGraalvmProduct.nix;
 
   graalvm-ce = callPackage ./graalvm-ce { };
diff --git a/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/default.nix b/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/default.nix
index b7f7db61097f..da5b59417e20 100644
--- a/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/graalvm-ce/default.nix
@@ -1,10 +1,10 @@
 { stdenv
 , fetchurl
-, graalvmCEPackages
+, graalvmPackages
 , useMusl ? false
 }:
 
-graalvmCEPackages.buildGraalvm {
+graalvmPackages.buildGraalvm {
   inherit useMusl;
   src = fetchurl (import ./hashes.nix).hashes.${stdenv.system};
   version = (import ./hashes.nix).version;
diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
new file mode 100644
index 000000000000..b31c6251be71
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -0,0 +1,11 @@
+{ lib
+, stdenv
+, callPackage
+, fetchurl
+}:
+
+{
+
+  buildGraalvm = callPackage ./buildGraalvm.nix;
+
+}
diff --git a/pkgs/development/compilers/graalvm/oracle/default.nix b/pkgs/development/compilers/graalvm/oracle/default.nix
new file mode 100644
index 000000000000..d82053c0748b
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/oracle/default.nix
@@ -0,0 +1,14 @@
+{ lib
+, stdenv
+, fetchurl
+, graalvmPackages
+, useMusl ? false
+}:
+
+graalvmPackages.buildGraalvm {
+  inherit useMusl;
+  src = fetchurl (import ./hashes.nix).hashes.${stdenv.system};
+  version = (import ./hashes.nix).version;
+  meta.platforms = builtins.attrNames (import ./hashes.nix).hashes;
+  meta.license = lib.licenses.unfree;
+}
diff --git a/pkgs/development/compilers/graalvm/oracle/hashes.nix b/pkgs/development/compilers/graalvm/oracle/hashes.nix
new file mode 100644
index 000000000000..a4d383e12949
--- /dev/null
+++ b/pkgs/development/compilers/graalvm/oracle/hashes.nix
@@ -0,0 +1,21 @@
+{
+  "version" = "21";
+  "hashes" = {
+    "aarch64-linux" = {
+      sha256 = "eb1eaf9d1e1e01263b0acd552552686084903ae11a9a7698a144ef8c3ee02dec";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21_linux-aarch64_bin.tar.gz";
+    };
+    "x86_64-linux" = {
+      sha256 = "be1ab3c9b08b5747b7cd577c991d25b52157cff1c8c5f290f8556c593b57a6f4";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21_linux-x64_bin.tar.gz";
+    };
+    "x86_64-darwin" = {
+      sha256 = "0744ab104998f8f45d9ae582134963f5d273286dff9aff586aed24f5f8434660";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21_macos-x64_bin.tar.gz";
+    };
+    "aarch64-darwin" = {
+      sha256 = "c2ca434adef1e497c8a4d942ae1dbf6bbd1c8174a6fcdafc65cde0e853285300";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21_macos-aarch64_bin.tar.gz";
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a590c236b41..2daaec05d922 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16481,9 +16481,12 @@ with pkgs;
   openjdk = jdk;
   openjdk_headless = jdk_headless;
 
+  graalvmPackages =
+    recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
   graalvmCEPackages =
     recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition { });
   graalvm-ce = graalvmCEPackages.graalvm-ce;
+  graalvm-oracle = callPackage ../development/compilers/graalvm/oracle { };
   buildGraalvmNativeImage = (callPackage ../build-support/build-graalvm-native-image {
     graalvmDrv = graalvm-ce;
   }).override;
