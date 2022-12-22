From: "Zoroark" <utybodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gradle: use gradle properties instead of wrapper
Date: Thu, 22 Dec 2022 18:28:25 +0000
Message-ID: <207308.patch.a68321f73248@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308/commits/a68321f7324846021f7d952c3a58ebfb53237471
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is better supported by tools like IntelliJ IDEA.
Also added tests for version and for toolchain support.
---
 .../tools/build-managers/gradle/default.nix   | 205 ++++++++++--------
 .../tools/build-managers/gradle/tests.nix     |  27 +++
 .../gradle/tests/toolchain/proj1/build.gradle |   9 +
 .../toolchain/proj1/src/main/java/Hello.java  |   5 +
 .../gradle/tests/toolchain/proj2/build.gradle |   9 +
 .../toolchain/proj2/src/main/java/Hello.java  |   5 +
 .../gradle/tests/toolchain/settings.gradle    |   1 +
 7 files changed, 170 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/gradle/tests.nix
 create mode 100644 pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
 create mode 100644 pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
 create mode 100644 pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle
 create mode 100644 pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java
 create mode 100644 pkgs/development/tools/build-managers/gradle/tests/toolchain/settings.gradle

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 5c81ba4b426b..28ccb60b6242 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -23,104 +23,125 @@ rec {
         "x86_64-darwin"
         "x86_64-linux"
         "x86_64-windows"
-      ]
+      ],
+
+      # If true, will generate a test in passthru.tests that verifies that:
+      # a) The package can be used with Java toolchains via the javaToolchains
+      #    argument
+      # b) Gradle correctly picks up toolchains managed via this package
+      # Obviously, only enable this for Gradle versions that support toolchains
+      # (Gradle 6+)
+      runToolchainTest ? false
     }:
 
-    { lib, stdenv, fetchurl, makeWrapper, unzip, ncurses5, ncurses6,
+    let
+      builder =
+        args@{ lib, stdenv, fetchurl, makeWrapper, unzip, ncurses5, ncurses6, callPackage,
 
-      # The JDK/JRE used for running Gradle.
-      java ? defaultJava,
+          # The JDK/JRE used for running Gradle.
+          java ? defaultJava,
 
-      # Additional JDK/JREs to be registered as toolchains.
-      # See https://docs.gradle.org/current/userguide/toolchains.html
-      javaToolchains ? [ ]
-    }:
-
-    stdenv.mkDerivation rec {
-      pname = "gradle";
-      inherit version;
-
-      src = fetchurl {
-        inherit sha256;
-        url =
-          "https://services.gradle.org/distributions/gradle-${version}-bin.zip";
-      };
-
-      dontBuild = true;
-
-      nativeBuildInputs = [ makeWrapper unzip ];
-      buildInputs = [ java ];
+          # Additional JDK/JREs to be registered as toolchains.
+          # See https://docs.gradle.org/current/userguide/toolchains.html
+          javaToolchains ? [ ]
+        }:
 
-      installPhase = with builtins;
         let
-          toolchain = rec {
-            prefix = x: "JAVA_TOOLCHAIN_NIX_${toString x}";
-            varDefs  = (lib.imap0 (i: x: "${prefix i} ${x}") javaToolchains);
-            varNames = lib.imap0 (i: x: prefix i) javaToolchains;
-            property = " -Porg.gradle.java.installations.fromEnv='${
-                 concatStringsSep "," varNames
-               }'";
+          gradle = stdenv.mkDerivation rec {
+            pname = "gradle";
+            inherit version;
+
+            src = fetchurl {
+              inherit sha256;
+              url =
+                "https://services.gradle.org/distributions/gradle-${version}-bin.zip";
+            };
+
+            dontBuild = true;
+
+            nativeBuildInputs = [ makeWrapper unzip ];
+            buildInputs = [ java ];
+
+            installPhase = with builtins;
+              let
+                javaHomeProperty = "org.gradle.java.home=" + java;
+                toolchainsProperty = "org.gradle.java.installations.paths=" + (concatStringsSep "," javaToolchains);
+                propDefs = concatStringsSep "\n" [ javaHomeProperty toolchainsProperty ];
+              in
+              ''
+                mkdir -pv $out/lib/gradle/
+                cp -rv lib/ $out/lib/gradle/
+
+                gradle_launcher_jar=$(echo $out/lib/gradle/lib/gradle-launcher-*.jar)
+                test -f $gradle_launcher_jar
+                echo '${propDefs}' > $out/lib/gradle/gradle.properties
+                makeWrapper ${java}/bin/java $out/bin/gradle \
+                  --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"
+              '';
+
+            dontFixup = !stdenv.isLinux;
+
+            fixupPhase =
+              let arch = if stdenv.is64bit then "amd64" else "i386";
+              in ''
+                for variant in "" "-ncurses5" "-ncurses6"; do
+                  mkdir "patching$variant"
+                  pushd "patching$variant"
+                  jar xf $out/lib/gradle/lib/native-platform-linux-${arch}$variant-${nativeVersion}.jar
+                  patchelf \
+                    --set-rpath "${stdenv.cc.cc.lib}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ncurses5 ncurses6 ]}" \
+                    net/rubygrapefruit/platform/linux-${arch}$variant/libnative-platform*.so
+                  jar cf native-platform-linux-${arch}$variant-${nativeVersion}.jar .
+                  mv native-platform-linux-${arch}$variant-${nativeVersion}.jar $out/lib/gradle/lib/
+                  popd
+                done
+
+                # The scanner doesn't pick up the runtime dependency in the jar.
+                # Manually add a reference where it will be found.
+                mkdir $out/nix-support
+                echo ${stdenv.cc.cc} > $out/nix-support/manual-runtime-dependencies
+                # Gradle will refuse to start without _both_ 5 and 6 versions of ncurses.
+                echo ${ncurses5} >> $out/nix-support/manual-runtime-dependencies
+                echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
+              '';
+
+            meta = with lib; {
+              inherit platforms;
+              description = "Enterprise-grade build system";
+              longDescription = ''
+                Gradle is a build system which offers you ease, power and freedom.
+                You can choose the balance for yourself. It has powerful multi-project
+                build support. It has a layer on top of Ivy that provides a
+                build-by-convention integration for Ivy. It gives you always the choice
+                between the flexibility of Ant and the convenience of a
+                build-by-convention behavior.
+              '';
+              homepage = "https://www.gradle.org/";
+              changelog = "https://docs.gradle.org/${version}/release-notes.html";
+              downloadPage = "https://gradle.org/next-steps/?version=${version}";
+              sourceProvenance = with sourceTypes; [
+                binaryBytecode
+                binaryNativeCode
+              ];
+              license = licenses.asl20;
+              maintainers = with maintainers; [ lorenzleutgeb liff ];
+            };
+
+            passthru.tests = (callPackage ./tests.nix { }) {
+              inherit gradle;
+              gradleWithToolchains =
+                let
+                  toolchains = [ jdk11 jdk17 ];
+                in
+                  if !runToolchainTest then null
+                  else if javaToolchains == toolchains then gradle # Avoids infinite recursion
+                  else builder (args // { javaToolchains = [ jdk11 jdk17 ]; });
+            };
           };
-          varDefs = concatStringsSep "\n" (map (x: "  --set ${x} \\")
-            ([ "JAVA_HOME ${java}" ] ++ toolchain.varDefs));
-        in ''
-          mkdir -pv $out/lib/gradle/
-          cp -rv lib/ $out/lib/gradle/
-
-          gradle_launcher_jar=$(echo $out/lib/gradle/lib/gradle-launcher-*.jar)
-          test -f $gradle_launcher_jar
-          makeWrapper ${java}/bin/java $out/bin/gradle \
-            ${varDefs}
-            --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain${toolchain.property}"
-        '';
-
-      dontFixup = !stdenv.isLinux;
-
-      fixupPhase = let arch = if stdenv.is64bit then "amd64" else "i386";
-      in ''
-        for variant in "" "-ncurses5" "-ncurses6"; do
-          mkdir "patching$variant"
-          pushd "patching$variant"
-          jar xf $out/lib/gradle/lib/native-platform-linux-${arch}$variant-${nativeVersion}.jar
-          patchelf \
-            --set-rpath "${stdenv.cc.cc.lib}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ncurses5 ncurses6 ]}" \
-            net/rubygrapefruit/platform/linux-${arch}$variant/libnative-platform*.so
-          jar cf native-platform-linux-${arch}$variant-${nativeVersion}.jar .
-          mv native-platform-linux-${arch}$variant-${nativeVersion}.jar $out/lib/gradle/lib/
-          popd
-        done
-
-        # The scanner doesn't pick up the runtime dependency in the jar.
-        # Manually add a reference where it will be found.
-        mkdir $out/nix-support
-        echo ${stdenv.cc.cc} > $out/nix-support/manual-runtime-dependencies
-        # Gradle will refuse to start without _both_ 5 and 6 versions of ncurses.
-        echo ${ncurses5} >> $out/nix-support/manual-runtime-dependencies
-        echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
-      '';
-
-      meta = with lib; {
-        inherit platforms;
-        description = "Enterprise-grade build system";
-        longDescription = ''
-          Gradle is a build system which offers you ease, power and freedom.
-          You can choose the balance for yourself. It has powerful multi-project
-          build support. It has a layer on top of Ivy that provides a
-          build-by-convention integration for Ivy. It gives you always the choice
-          between the flexibility of Ant and the convenience of a
-          build-by-convention behavior.
-        '';
-        homepage = "https://www.gradle.org/";
-        changelog = "https://docs.gradle.org/${version}/release-notes.html";
-        downloadPage = "https://gradle.org/next-steps/?version=${version}";
-        sourceProvenance = with sourceTypes; [
-          binaryBytecode
-          binaryNativeCode
-        ];
-        license = licenses.asl20;
-        maintainers = with maintainers; [ lorenzleutgeb liff ];
-      };
-    };
+        in
+        gradle;
+    in
+    builder;
 
   # NOTE: Default JDKs that are hardcoded below must be LTS versions
   # and respect the compatibility matrix at
@@ -138,6 +159,7 @@ rec {
     nativeVersion = "0.22-milestone-24";
     sha256 = "11qz1xjfihnlvsblqqnd49kmvjq86pzqcylj6k1zdvxl4dd60iv1";
     defaultJava = jdk17;
+    runToolchainTest = true;
   };
 
   gradle_6 = gen {
@@ -145,5 +167,6 @@ rec {
     nativeVersion = "0.22-milestone-20";
     sha256 = "16iqh4bn7ndch51h2lgkdqyyhnd91fdfjx55fa3z3scdacl0491y";
     defaultJava = jdk11;
+    runToolchainTest = true;
   };
 }
diff --git a/pkgs/development/tools/build-managers/gradle/tests.nix b/pkgs/development/tools/build-managers/gradle/tests.nix
new file mode 100644
index 000000000000..90ec4d3e70c9
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/tests.nix
@@ -0,0 +1,27 @@
+{ runCommand, testers, jdk11, jdk17, stdenv }:
+{ gradle, gradleWithToolchains ? null }:
+
+{
+  version = testers.testVersion {
+    package = gradle;
+  };
+} // (
+  if gradleWithToolchains != null then
+    let
+      src = ./tests/toolchain;
+    in
+    {
+      checkToolchain = stdenv.mkDerivation {
+        nativeBuildInputs = [ gradleWithToolchains ];
+        name = "gradle-toolchain";
+        src = ./tests/toolchain;
+        installPhase = ''
+          mkdir $out
+          cp -r * $out
+          cd $out
+          ${gradleWithToolchains}/bin/gradle build
+        '';
+      };
+    }
+  else { }
+)
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
new file mode 100644
index 000000000000..41ea2f696c3f
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
@@ -0,0 +1,9 @@
+plugins {
+	id 'java'
+}
+
+java {
+    toolchain {
+        languageVersion = JavaLanguageVersion.of(11)
+    }
+}
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
new file mode 100644
index 000000000000..8d76b7b53707
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
@@ -0,0 +1,5 @@
+class Hello {
+    public static void main(String[] args) {
+        System.out.println("Hello, world!");
+    }
+}
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle
new file mode 100644
index 000000000000..4508ed531c00
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle
@@ -0,0 +1,9 @@
+plugins {
+	id 'java'
+}
+
+java {
+    toolchain {
+        languageVersion = JavaLanguageVersion.of(17)
+    }
+}
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java
new file mode 100644
index 000000000000..8d76b7b53707
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java
@@ -0,0 +1,5 @@
+class Hello {
+    public static void main(String[] args) {
+        System.out.println("Hello, world!");
+    }
+}
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/settings.gradle b/pkgs/development/tools/build-managers/gradle/tests/toolchain/settings.gradle
new file mode 100644
index 000000000000..9835bc50272f
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/settings.gradle
@@ -0,0 +1 @@
+include "proj1", "proj2"
