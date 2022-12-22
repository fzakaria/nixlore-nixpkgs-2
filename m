From: "Zoroark" <utybodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gradle: various fixes from review
Date: Thu, 22 Dec 2022 18:28:26 +0000
Message-ID: <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308/commits/f8be95e87dcf6f8785ce659c5ad7a98012d39fd0
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/gradle/default.nix   | 42 +++++++++++--------
 .../tools/build-managers/gradle/tests.nix     | 10 ++++-
 .../gradle/tests/toolchain/proj1/build.gradle |  5 +++
 .../toolchain/proj1/src/main/java/Hello.java  |  7 +++-
 .../gradle/tests/toolchain/proj2/build.gradle |  5 +++
 .../toolchain/proj2/src/main/java/Hello.java  |  7 +++-
 6 files changed, 56 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 28ccb60b6242..ad979a58ccf1 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -25,13 +25,19 @@ rec {
         "x86_64-windows"
       ],
 
-      # If true, will generate a test in passthru.tests that verifies that:
+      # Set to true if this Gradle version supports JVM toolchains
+      # (see here for more info: https://docs.gradle.org/current/userguide/toolchains.html#sec:consuming).
+      #
+      # Toolchains were added in Gradle 6.7. For >=6.7 versions, set this to
+      # true (or false if you want to disable this package's toolchain support).
+      # For <6.7 versions, set this to false or passthru.tests will fail!
+      #
+      # If true, this will enable the 'toolchains' attreibute and generate a
+      # test in passthru.tests that verifies that:
       # a) The package can be used with Java toolchains via the javaToolchains
       #    argument
       # b) Gradle correctly picks up toolchains managed via this package
-      # Obviously, only enable this for Gradle versions that support toolchains
-      # (Gradle 6+)
-      runToolchainTest ? false
+      hasToolchainSupport ? false
     }:
 
     let
@@ -66,7 +72,10 @@ rec {
               let
                 javaHomeProperty = "org.gradle.java.home=" + java;
                 toolchainsProperty = "org.gradle.java.installations.paths=" + (concatStringsSep "," javaToolchains);
-                propDefs = concatStringsSep "\n" [ javaHomeProperty toolchainsProperty ];
+                toolchainsPropertyWithCheck = 
+                if (hasToolchainSupport || (length javaToolchains) == 0) then toolchainsProperty
+                else lib.warn "This Gradle version (${version}) does not have toolchain support, yet the 'javaToolchains' list is not empty. The used toolchain will be ignored by Gradle." toolchainsProperty;
+                propDefs = concatStringsSep "\n" [ javaHomeProperty toolchainsPropertyWithCheck ];
               in
               ''
                 mkdir -pv $out/lib/gradle/
@@ -127,16 +136,15 @@ rec {
               maintainers = with maintainers; [ lorenzleutgeb liff ];
             };
 
-            passthru.tests = (callPackage ./tests.nix { }) {
-              inherit gradle;
-              gradleWithToolchains =
-                let
-                  toolchains = [ jdk11 jdk17 ];
-                in
-                  if !runToolchainTest then null
-                  else if javaToolchains == toolchains then gradle # Avoids infinite recursion
-                  else builder (args // { javaToolchains = [ jdk11 jdk17 ]; });
-            };
+            passthru.tests = (callPackage ./tests.nix { }) { inherit gradle; } //
+              lib.optionalAttrs hasToolchainSupport {
+                gradleWithToolchains =
+                  let
+                    toolchains = [ jdk11 jdk17 ];
+                  in
+                  if javaToolchains == toolchains then gradle # Avoids infinite recursion
+                  else builder (args // { javaToolchains = toolchains; });
+              };
           };
         in
         gradle;
@@ -159,7 +167,7 @@ rec {
     nativeVersion = "0.22-milestone-24";
     sha256 = "11qz1xjfihnlvsblqqnd49kmvjq86pzqcylj6k1zdvxl4dd60iv1";
     defaultJava = jdk17;
-    runToolchainTest = true;
+    hasToolchainSupport = true;
   };
 
   gradle_6 = gen {
@@ -167,6 +175,6 @@ rec {
     nativeVersion = "0.22-milestone-20";
     sha256 = "16iqh4bn7ndch51h2lgkdqyyhnd91fdfjx55fa3z3scdacl0491y";
     defaultJava = jdk11;
-    runToolchainTest = true;
+    hasToolchainSupport = true;
   };
 }
diff --git a/pkgs/development/tools/build-managers/gradle/tests.nix b/pkgs/development/tools/build-managers/gradle/tests.nix
index 90ec4d3e70c9..69fd67a5e401 100644
--- a/pkgs/development/tools/build-managers/gradle/tests.nix
+++ b/pkgs/development/tools/build-managers/gradle/tests.nix
@@ -19,7 +19,15 @@
           mkdir $out
           cp -r * $out
           cd $out
-          ${gradleWithToolchains}/bin/gradle build
+          set -o pipefail
+          ${gradleWithToolchains}/bin/gradle :proj1:run :proj2:run | tee output.log
+          if [ $? != 0 ]; then
+            echo "Non-zero output from Gradle"
+            exit $?
+          fi;
+
+          echo "Correctly detected JDKs (should have 11 and 17):"
+          grep "JDK version: 11" output.log && grep "JDK version: 17" output.log
         '';
       };
     }
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
index 41ea2f696c3f..670af1cee782 100644
--- a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
@@ -1,5 +1,6 @@
 plugins {
 	id 'java'
+    id 'application'
 }
 
 java {
@@ -7,3 +8,7 @@ java {
         languageVersion = JavaLanguageVersion.of(11)
     }
 }
+
+application {
+    mainClass = 'Hello'
+}
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
index 8d76b7b53707..a04e5b584409 100644
--- a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
@@ -1,5 +1,10 @@
 class Hello {
     public static void main(String[] args) {
-        System.out.println("Hello, world!");
+        var version = Runtime.version().feature();
+        System.out.println("JDK version: " + version);
+        if (version != 11) {
+            System.out.println("Wrong JDK version!");
+            System.exit(1);
+        }
     }
 }
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle
index 4508ed531c00..98060ef57c07 100644
--- a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/build.gradle
@@ -1,5 +1,6 @@
 plugins {
 	id 'java'
+    id 'application'
 }
 
 java {
@@ -7,3 +8,7 @@ java {
         languageVersion = JavaLanguageVersion.of(17)
     }
 }
+
+application {
+    mainClass = 'Hello'
+}
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java
index 8d76b7b53707..5eedf0f9c0d5 100644
--- a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj2/src/main/java/Hello.java
@@ -1,5 +1,10 @@
 class Hello {
     public static void main(String[] args) {
-        System.out.println("Hello, world!");
+        var version = Runtime.version().feature();
+        System.out.println("JDK version: " + version);
+        if (version != 17) {
+            System.out.println("Wrong JDK version!");
+            System.exit(1);
+        }
     }
 }
