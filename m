From: "Vaci Koblizek" <vaci.koblizek@auguration.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aeronmd: 1.40.0 Aeron C media driver
Date: Fri, 17 Mar 2023 14:49:28 +0000
Message-ID: <221668.patch.fc6bab835006@nixpkgs.nixlore.dev>
In-Reply-To: <221668@nixpkgs.nixlore.dev>
References: <221668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221668/commits/fc6bab8350066f8cf2ebcd6354dc9b74a304fc03
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/aeron/default.nix         | 49 ++++++-------
 pkgs/servers/aeronmd/0001-jar.patch    | 15 ++++
 pkgs/servers/aeronmd/0002-codecs.patch | 15 ++++
 pkgs/servers/aeronmd/default.nix       | 98 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 5 files changed, 152 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/servers/aeronmd/0001-jar.patch
 create mode 100644 pkgs/servers/aeronmd/0002-codecs.patch
 create mode 100644 pkgs/servers/aeronmd/default.nix

diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
index b94b5f7f154c..f9004fb675db 100644
--- a/pkgs/servers/aeron/default.nix
+++ b/pkgs/servers/aeron/default.nix
@@ -33,16 +33,17 @@ let
 
     buildPhase = ''
       export GRADLE_USER_HOME=$(mktemp -d);
-      gradle \
-          --no-daemon \
-        build \
-          -Dorg.gradle.java.home="${jdk11.home}" \
-          -x test \
-          -x checkstyleMain \
-          -x checkstyleGenerated \
-          -x checkstyleGeneratedTest \
-          -x checkstyleMain \
-          -x checkstyleTest
+      gradle :aeron-all:assemble \
+        --project-prop VERSION=${version} \
+        --no-daemon \
+        --console=plain \
+        --quiet \
+        --no-configuration-cache \
+        --no-build-cache \
+        --max-workers $NIX_BUILD_CORES \
+        --system-prop org.gradle.java.home="${jdk11.home}" \
+        --exclude-task test \
+        --exclude-task javadoc
     '';
 
     # Mavenize dependency paths
@@ -56,7 +57,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-QRL3y7HF6/pWsC5MbtIqhZ4HR8jcWtQG6x9kajeoNMY=";
+    outputHash = "sha256-xwk1hwdOmRWtCXL7gXqky+2gMC9A4lvIuSq3U9PZ0o8=";
   };
 
   # Point to our local deps repo
@@ -109,18 +110,15 @@ in stdenv.mkDerivation rec {
     export GRADLE_USER_HOME=$(mktemp -d)
     cp ${buildSrc} ./buildSrc/build.gradle
 
-    gradle -PVERSION=${version} \
-        --offline \
-        --no-daemon \
-        --init-script "${gradleInit}" \
-      build \
-        -Dorg.gradle.java.home="${jdk11.home}" \
-        -x test \
-        -x checkstyleMain \
-        -x checkstyleGenerated \
-        -x checkstyleGeneratedTest \
-        -x checkstyleMain \
-        -x checkstyleTest
+    gradle :aeron-all:clean :aeron-all:assemble \
+      --project-prop VERSION=${version} \
+      --offline \
+      --no-daemon \
+      --init-script "${gradleInit}" \
+      --max-workers $NIX_BUILD_CORES \
+      --system-prop org.gradle.java.home="${jdk11.home}" \
+      --exclude-task test \
+      --exclude-task javadoc
 
     runHook postBuild
   '';
@@ -129,10 +127,7 @@ in stdenv.mkDerivation rec {
     runHook preInstall
 
     install -D --mode=0444 --target-directory="$out/share/java" \
-      "./aeron-all/build/libs/aeron-all-${version}.jar" \
-      "./aeron-agent/build/libs/aeron-agent-${version}.jar" \
-      "./aeron-archive/build/libs/aeron-archive-${version}.jar" \
-      "./aeron-client/build/libs/aeron-client-${version}.jar"
+      "./aeron-all/build/libs/aeron-all-${version}.jar"
 
     runHook postInstall
   '';
diff --git a/pkgs/servers/aeronmd/0001-jar.patch b/pkgs/servers/aeronmd/0001-jar.patch
new file mode 100644
index 000000000000..a1aa97aa2efc
--- /dev/null
+++ b/pkgs/servers/aeronmd/0001-jar.patch
@@ -0,0 +1,15 @@
+index 569bc666f..f399b32cb 100755
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -306,7 +306,7 @@ if (BUILD_AERON_ARCHIVE_API)
+         "${CMAKE_CURRENT_SOURCE_DIR}}/aeron-archive/src/main/java/*.java")
+ 
+     add_custom_command(OUTPUT ${AERON_ALL_JAR}
+-        COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} ${GRADLE_WRAPPER} :aeron-all:clean :aeron-all:assemble --no-daemon -x javadoc --console=plain -q
++        COMMAND echo Copying aeron-all jar
+         DEPENDS ${AERON_ALL_SOURCES}
+         WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
+         COMMENT "Generating aeron-all jar")
+-- 
+2.34.1
+
diff --git a/pkgs/servers/aeronmd/0002-codecs.patch b/pkgs/servers/aeronmd/0002-codecs.patch
new file mode 100644
index 000000000000..926268913538
--- /dev/null
+++ b/pkgs/servers/aeronmd/0002-codecs.patch
@@ -0,0 +1,15 @@
+index 40b941391..148fea519 100644
+--- a/aeron-archive/src/main/cpp/CMakeLists.txt
++++ b/aeron-archive/src/main/cpp/CMakeLists.txt
+@@ -59,7 +59,7 @@ set(GENERATED_CODECS
+     ${ARCHIVE_CODEC_TARGET_DIR}/aeron_archive_client/RecordingSignalEvent.h)
+ 
+ add_custom_command(OUTPUT ${GENERATED_CODECS}
+-    COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} ${GRADLE_WRAPPER} -Dcodec.target.dir=${ARCHIVE_CODEC_TARGET_DIR} :aeron-archive:generateCppCodecs --no-daemon --console=plain -q
++    COMMAND echo Copying codecs
+     DEPENDS ${CODEC_SCHEMA} aeron-all-jar
+     WORKING_DIRECTORY ${ARCHIVE_CODEC_WORKING_DIR}
+     COMMENT "Generating C++ Archive codecs")
+-- 
+2.34.1
+
diff --git a/pkgs/servers/aeronmd/default.nix b/pkgs/servers/aeronmd/default.nix
new file mode 100644
index 000000000000..7fc22bfe623e
--- /dev/null
+++ b/pkgs/servers/aeronmd/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  aeron,
+  cmake,
+  makeWrapper,
+  gradle,
+  glib,
+  jdk11,
+  libbsd,
+  perl,
+  util-linux,
+  writeText,
+  zlib
+}:
+
+let
+  pname = "aeronmd";
+  version = aeron.version;
+  src = aeron.src;
+
+  deps = stdenv.mkDerivation {
+    name = "${pname}-deps";
+    inherit src;
+
+    nativeBuildInputs = [
+      gradle
+      jdk11
+      perl
+    ];
+
+    buildPhase = ''
+      export GRADLE_USER_HOME=$(mktemp -d)
+      gradle \
+        :aeron-archive:generateCppCodecs \
+        --no-daemon \
+        --console=plain \
+        --quiet \
+        --no-configuration-cache \
+        --no-build-cache \
+        --max-workers $NIX_BUILD_CORES \
+        --system-prop org.gradle.java.home="${jdk11.home}" \
+        --system-prop codec.target.dir=codecs \
+        --exclude-task test \
+        --exclude-task javadoc
+    '';
+
+    installPhase = ''
+      mkdir --parents "$out/aeron_archive_client"
+      cp --recursive aeron-archive/codecs/aeron_archive_client "$out/aeron_archive_client"
+    '';
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-YYkgzb9oqvKoxxzfSV90sZnSYK/HjV2S3KiMA4Y5JTI=";
+ };
+
+in stdenv.mkDerivation rec {
+
+  inherit pname src version;
+
+  nativeBuildInputs = [
+    aeron
+    cmake
+    jdk11
+    util-linux
+  ];
+
+  buildInputs = [
+    libbsd
+    zlib
+  ];
+
+  patches = [
+    ./0001-jar.patch
+    ./0002-codecs.patch
+  ];
+
+  cmakeFlags = [
+    "-DAERON_TESTS=OFF"
+    "-DAERON_SYSTEM_TESTS=OFF"
+  ];
+
+  preBuild = ''
+    mkdir --parents "./aeron-all/build/libs"
+    ln -s "${aeron}/share/java/aeron-all-${version}.jar" "./aeron-all/build/libs/aeron-all-${version}.jar"
+    ln -s "${deps}/aeron_archive_client" "generated"
+  '';
+
+  meta = with lib; {
+    description = "Low-latency messaging media driver";
+    homepage = "https://aeron.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.vaci ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5478073b06a8..da4f165f4f41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17182,6 +17182,8 @@ with pkgs;
 
   aeron = callPackage ../servers/aeron { };
 
+  aeronmd = callPackage ../servers/aeronmd { };
+
   inherit (callPackage ../development/tools/alloy { })
     alloy5
     alloy6
