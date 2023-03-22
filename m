From: "Vaci K" <vaci@vaci.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aeron-cpp: init at 1.40.0
Date: Wed, 22 Mar 2023 16:38:25 +0000
Message-ID: <222561.patch.a5f1ce3c6d09@nixpkgs.nixlore.dev>
In-Reply-To: <222561@nixpkgs.nixlore.dev>
References: <222561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222561/commits/a5f1ce3c6d099fec5536b92dd4fb65d44a1a3ae1
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/aeron-cpp/0001-jar.patch        |  13 +++
 .../libraries/aeron-cpp/0002-codecs.patch     |  16 +++
 .../libraries/aeron-cpp/default.nix           | 102 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 133 insertions(+)
 create mode 100644 pkgs/development/libraries/aeron-cpp/0001-jar.patch
 create mode 100644 pkgs/development/libraries/aeron-cpp/0002-codecs.patch
 create mode 100644 pkgs/development/libraries/aeron-cpp/default.nix

diff --git a/pkgs/development/libraries/aeron-cpp/0001-jar.patch b/pkgs/development/libraries/aeron-cpp/0001-jar.patch
new file mode 100644
index 000000000000..4f32cdca2d8c
--- /dev/null
+++ b/pkgs/development/libraries/aeron-cpp/0001-jar.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a28de4942..ad4351740 100755
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -301,7 +301,7 @@ if (BUILD_AERON_ARCHIVE_API)
+         "${CMAKE_CURRENT_SOURCE_DIR}}/aeron-archive/src/main/java/*.java")
+ 
+     add_custom_command(OUTPUT ${AERON_ALL_JAR}
+-        COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} ${GRADLE_WRAPPER} :aeron-all:clean :aeron-all:assemble --no-daemon -x javadoc --console=plain -q
++        COMMAND echo Skipping aeron-all jar
+         DEPENDS ${AERON_ALL_SOURCES}
+         WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
+         COMMENT "Generating aeron-all jar")
diff --git a/pkgs/development/libraries/aeron-cpp/0002-codecs.patch b/pkgs/development/libraries/aeron-cpp/0002-codecs.patch
new file mode 100644
index 000000000000..5205f1e6bd9e
--- /dev/null
+++ b/pkgs/development/libraries/aeron-cpp/0002-codecs.patch
@@ -0,0 +1,16 @@
+diff --git a/aeron-archive/src/main/cpp/CMakeLists.txt b/aeron-archive/src/main/cpp/CMakeLists.txt
+index 40b941391..148fea519 100644
+--- a/aeron-archive/src/main/cpp/CMakeLists.txt
++++ b/aeron-archive/src/main/cpp/CMakeLists.txt
+@@ -59,7 +59,7 @@ set(GENERATED_CODECS
+     ${ARCHIVE_CODEC_TARGET_DIR}/aeron_archive_client/RecordingSignalEvent.h)
+ 
+ add_custom_command(OUTPUT ${GENERATED_CODECS}
+-    COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} ${GRADLE_WRAPPER} -Dcodec.target.dir=${ARCHIVE_CODEC_TARGET_DIR} :aeron-archive:generateCppCodecs --no-daemon --console=plain -q
++    COMMAND echo Skipping codecs
+     DEPENDS ${CODEC_SCHEMA} aeron-all-jar
+     WORKING_DIRECTORY ${ARCHIVE_CODEC_WORKING_DIR}
+     COMMENT "Generating C++ Archive codecs")
+-- 
+2.34.1
+
diff --git a/pkgs/development/libraries/aeron-cpp/default.nix b/pkgs/development/libraries/aeron-cpp/default.nix
new file mode 100644
index 000000000000..26c480f112e4
--- /dev/null
+++ b/pkgs/development/libraries/aeron-cpp/default.nix
@@ -0,0 +1,102 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, fetchMavenArtifact
+, jdk11
+, libbsd
+, libuuid
+, makeWrapper
+, pkg-config
+, zlib
+}:
+
+let
+  pname = "aeron-cpp";
+  version = "1.40.0";
+
+  agrona = fetchMavenArtifact {
+    version = "1.17.1";
+    artifactId = "agrona";
+    groupId = "org.agrona";
+    sha256 = "sha256-ym/3Y/2T3c9d0ri59g3Jd6LWRPHxZm/9nPf9Y3q20/0=";
+  };
+
+  sbeTool = fetchMavenArtifact {
+    version = "1.27.0";
+    artifactId = "sbe-tool";
+    groupId = "uk.co.real-logic";
+    sha256 = "sha256-nysjp+9cuM4cRz5kHk3U/R6nnyFq9Worql69tZQwv4A=";
+  };
+
+  src = fetchFromGitHub {
+    owner = "real-logic";
+    repo = "aeron";
+    rev = version;
+    sha256 = "sha256-4C5YofA/wxwa7bfc6IqsDrw8CLQWKoVBCIe8Ec7ifAg=";
+  };
+
+  codecs = stdenv.mkDerivation {
+    name = "${pname}-codecs";
+    inherit src;
+
+    nativeBuildInputs = [
+      jdk11
+    ];
+
+    buildPhase = ''
+      "${jdk11}/bin/java" \
+        -cp "${sbeTool.jar}:${agrona.jar}" \
+        -Dsbe.output.dir="$out" \
+        -Dsbe.target.language=Cpp \
+        -Dsbe.target.namespace=aeron.archive.client \
+        -Dsbe.validation.xsd=aeron-archive/src/main/resources/archive/fpl/sbe.xsd \
+        -Dsbe.validation.stop.on.error=true \
+        uk.co.real_logic.sbe.SbeTool \
+        aeron-archive/src/main/resources/archive/aeron-archive-codecs.xml
+    '';
+
+    dontInstall = true;
+  };
+
+in
+
+stdenv.mkDerivation rec {
+  inherit pname src version;
+
+  buildInputs = [
+    libbsd
+    libuuid
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    codecs
+    cmake
+    jdk11
+    makeWrapper
+    pkg-config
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
+    ln --symbolic "${codecs}" generated
+  '';
+
+  meta = with lib; {
+    description = "Low-latency messaging library";
+    homepage = "https://aeron.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.vaci ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f135e31d6c5f..2190c165100e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19182,6 +19182,8 @@ with pkgs;
 
   adslib = callPackage ../development/libraries/adslib { };
 
+  aeron-cpp = callPackage ../development/libraries/aeron-cpp { };
+
   afflib = callPackage ../development/libraries/afflib { };
 
   aften = callPackage ../development/libraries/aften { };
