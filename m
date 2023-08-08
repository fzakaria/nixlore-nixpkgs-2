From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Build from source now
Date: Tue, 08 Aug 2023 12:45:31 +0000
Message-ID: <247936.patch.097f62ba0881@nixpkgs.nixlore.dev>
In-Reply-To: <247936@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936/commits/097f62ba08811808f6279b7d1d54073cd1cf3eaa
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/tango-controls/astor.nix           |  41 +++++++
 .../system/tango-controls/cpptango.nix        |  82 ++++++++++++++
 .../system/tango-controls/default.nix         | 105 ++----------------
 .../system/tango-controls/fix-pc-file.patch   |  26 +++++
 .../system/tango-controls/jive.nix            |  39 +++++++
 .../system/tango-controls/pogo.nix            |  65 +++++++++++
 .../tango-controls/sd_notify_cmake.patch      |  12 +-
 .../tango-controls/tango-access-control.nix   |  45 ++++++++
 .../system/tango-controls/tango-admin.nix     |  37 ++++++
 .../system/tango-controls/tango-database.nix  |  46 ++++++++
 .../system/tango-controls/tango-idl.nix       |  35 ++++++
 .../system/tango-controls/tango-starter.nix   |  37 ++++++
 .../system/tango-controls/tango-test.nix      |  35 ++++++
 13 files changed, 506 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/applications/system/tango-controls/astor.nix
 create mode 100644 pkgs/applications/system/tango-controls/cpptango.nix
 create mode 100644 pkgs/applications/system/tango-controls/fix-pc-file.patch
 create mode 100644 pkgs/applications/system/tango-controls/jive.nix
 create mode 100644 pkgs/applications/system/tango-controls/pogo.nix
 create mode 100644 pkgs/applications/system/tango-controls/tango-access-control.nix
 create mode 100644 pkgs/applications/system/tango-controls/tango-admin.nix
 create mode 100644 pkgs/applications/system/tango-controls/tango-database.nix
 create mode 100644 pkgs/applications/system/tango-controls/tango-idl.nix
 create mode 100644 pkgs/applications/system/tango-controls/tango-starter.nix
 create mode 100644 pkgs/applications/system/tango-controls/tango-test.nix

diff --git a/pkgs/applications/system/tango-controls/astor.nix b/pkgs/applications/system/tango-controls/astor.nix
new file mode 100644
index 000000000000..d3fce9598a64
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/astor.nix
@@ -0,0 +1,41 @@
+{ fetchFromGitLab
+, lib
+, makeWrapper
+, jre
+, maven
+}:
+maven.buildMavenPackage rec {
+  pname = "astor";
+  # tango 9.4.2 bundles astor version 7.4.4, but this doesn't install
+  # properly ("mainClass" attribute missing), so we take a newer one
+  version = "7.5.3";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = pname;
+    rev = version;
+    hash = "sha256-XqZMIYtpGv9jpS3l1OD1BPzeeH+RDZImfzemrktRRrQ=";
+  };
+
+  mvnHash = "sha256-w37+COCV5Rs/9ayCypa4x3LWHqzq1kaYBoM64kSaPfk=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/astor
+    install -Dm644 target/Astor-${version}-jar-with-dependencies.jar $out/share/astor/astor.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/astor --add-flags "-jar $out/share/astor/astor.jar"
+  '';
+
+  meta = with lib; {
+    description = "Administration tool for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/cpptango.nix b/pkgs/applications/system/tango-controls/cpptango.nix
new file mode 100644
index 000000000000..ac66f4b6f9b0
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/cpptango.nix
@@ -0,0 +1,82 @@
+{ cmake
+, cppzmq
+, doxygen
+, fetchurl
+, fetchFromGitLab
+, tango-idl
+, graphviz
+, lib
+, libjpeg_turbo
+, libsodium
+, pkg-config
+, stdenv
+, zeromq
+, omniorb
+, zlib
+}:
+let
+  # tango doesn't support the latest version of omniorb
+  omniorb_4_2 = omniorb.overrideAttrs (self: super: rec {
+    version = "4.2.5";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${version}/omniORB-${version}.tar.bz2";
+      sha256 = "1fvkw3pn9i2312n4k3d4s7892m91jynl8g1v2z0j8k1gzfczjp7h";
+    };
+  });
+in
+stdenv.mkDerivation rec {
+  pname = "cpptango";
+  version = "9.4.2";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = pname;
+    rev = version;
+    hash = "sha256-ji5Ti5Lc4wKYydgAzj+rZiCcVZHCzy/NUqh+koO5rhg=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [
+    zlib
+    omniorb_4_2
+    zeromq
+    cppzmq
+    tango-idl
+    libjpeg_turbo
+    libsodium
+    doxygen
+    # needed for the docs
+    graphviz
+  ];
+  propagatedBuildInputs = [
+    omniorb_4_2
+    cppzmq
+    zeromq
+    libjpeg_turbo
+    libsodium
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+  ];
+
+  postPatch = ''
+    sed -i -e 's#Requires: libzmq#Requires: libzmq cppzmq#' -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' tango.pc.cmake
+  '';
+
+  meta = with lib; {
+    description = "Open Source solution for SCADA and DCS";
+    longDescription = ''
+      Tango Controls is a toolkit for connecting hardware and software together. It is a mature software which is used by tens of sites to run highly complicated accelerator complexes and experiments 24 hours a day. It is free and Open Source. It is ideal for small and large installations. It provides full support for 3 programming languages - C++, Python and Java.
+    '';
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
index 46288a33c0a2..cc428907907e 100644
--- a/pkgs/applications/system/tango-controls/default.nix
+++ b/pkgs/applications/system/tango-controls/default.nix
@@ -1,95 +1,14 @@
-{ cmake
-, cppzmq
-, doxygen
-, fetchurl
-, graphviz
-, lib
-, libjpeg_turbo
-, libsodium
-, mariadb-connector-c
-, openjdk11
-, pkg-config
-, python3
-, stdenv
-, systemd
-, zeromq
-, omniorb
-, zlib
+{ callPackage
 }:
-let
-  # tango doesn't support the latest version of omniorb
-  omniorb_4_2 = omniorb.overrideAttrs (self: super: rec {
-    version = "4.2.5";
-
-    src = fetchurl {
-      url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${version}/omniORB-${version}.tar.bz2";
-      sha256 = "1fvkw3pn9i2312n4k3d4s7892m91jynl8g1v2z0j8k1gzfczjp7h";
-    };
-  });
-in
-stdenv.mkDerivation rec {
-  pname = "tango-controls";
-  version = "9.4.2";
-
-  src = fetchurl {
-    url = "https://gitlab.com/api/v4/projects/24125890/packages/generic/TangoSourceDistribution/${version}/tango-${version}.tar.gz";
-    hash = "sha256-3KQYBNd450gBRqJBa0SHXWXIADfpdNPeBLskXGTPqBY=";
-  };
-
-  enableParallelBuilding = true;
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [
-    zlib
-    omniorb_4_2
-    zeromq
-    cppzmq
-    libjpeg_turbo
-    mariadb-connector-c
-    libsodium
-    doxygen
-    # needed for the docs
-    graphviz
-  ] ++ lib.optional stdenv.isLinux systemd;
-  propagatedBuildInputs = [ omniorb_4_2 cppzmq zeromq libjpeg_turbo ];
-
-  cmakeFlags = [
-    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb${stdenv.hostPlatform.extensions.sharedLibrary}"
-    "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
-    "-DMySQL_EXECUTABLE=${mariadb-connector-c}/bin/mariadb"
-    "-DCMAKE_VERBOSE_MAKEFILE=TRUE"
-    "-DCMAKE_SKIP_RPATH=ON"
-    "-DTSD_TAC=ON"
-    "-DTSD_JAVA_PATH=${openjdk11}"
-  ];
-
-  # To build proper systemd services for Tango, we need a way to tell when the DB service is started.
-  # This patch adds systemd support for this.
-  patches = lib.optional stdenv.isLinux ./sd_notify_cmake.patch;
-
-  postPatch = ''
-    sed -i -e 's#Requires: libzmq#Requires: libzmq cppzmq#' -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' lib/cpp/tango.pc.cmake
-    sed -i -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' lib/idl/tangoidl.pc.cmake
-  '';
-
-  # Make sql migration scripts executable from anywhere (don't depend on relative paths)
-  postInstall = ''
-    mkdir -p $out/share/sql
-    for fn in cppserver/database/*sql; do
-      sed -e "s#^source #source $out/share/sql/#" "$fn" > $out/share/sql/$(basename "$fn")
-    done
-  '';
-
-  meta = with lib; {
-    description = "Open Source solution for SCADA and DCS";
-    longDescription = ''
-      Tango Controls is a toolkit for connecting hardware and software together. It is a mature software which is used by tens of sites to run highly complicated accelerator complexes and experiments 24 hours a day. It is free and Open Source. It is ideal for small and large installations. It provides full support for 3 programming languages - C++, Python and Java.
-    '';
-    homepage = "https://www.tango-controls.org";
-    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
-    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ pmiddend ];
-    platforms = platforms.unix;
-  };
-
+rec {
+  cpptango = callPackage ./cpptango.nix { inherit tango-idl; };
+  tango-idl = callPackage ./tango-idl.nix { };
+  database = callPackage ./tango-database.nix { inherit cpptango; };
+  access-control = callPackage ./tango-access-control.nix { inherit cpptango; };
+  starter = callPackage ./tango-starter.nix { inherit cpptango; };
+  admin = callPackage ./tango-admin.nix { inherit cpptango; };
+  test = callPackage ./tango-test.nix { inherit cpptango; };
+  pogo = callPackage ./pogo.nix { };
+  jive = callPackage ./jive.nix { };
+  astor = callPackage ./astor.nix { };
 }
diff --git a/pkgs/applications/system/tango-controls/fix-pc-file.patch b/pkgs/applications/system/tango-controls/fix-pc-file.patch
new file mode 100644
index 000000000000..ba3da4610226
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/fix-pc-file.patch
@@ -0,0 +1,26 @@
+diff --git a/lib/cpp/tango.pc.cmake b/lib/cpp/tango.pc.cmake
+index 39facaf..2ac216c 100644
+--- a/lib/cpp/tango.pc.cmake
++++ b/lib/cpp/tango.pc.cmake
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}/bin
+ includedir=${prefix}/include
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @CMAKE_PROJECT_NAME@
+ Description: Tango client/server API library
+diff --git a/lib/idl/tangoidl.pc.cmake b/lib/idl/tangoidl.pc.cmake
+index 8ff1231..dde5aeb 100644
+--- a/lib/idl/tangoidl.pc.cmake
++++ b/lib/idl/tangoidl.pc.cmake
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+ includedir=${prefix}/include
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @CMAKE_PROJECT_NAME@
+ Description: TANGO IDL
diff --git a/pkgs/applications/system/tango-controls/jive.nix b/pkgs/applications/system/tango-controls/jive.nix
new file mode 100644
index 000000000000..7d4dd65aeee2
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/jive.nix
@@ -0,0 +1,39 @@
+{ fetchFromGitLab
+, lib
+, makeWrapper
+, jre
+, maven
+}:
+maven.buildMavenPackage rec {
+  pname = "jive";
+  version = "7.36";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = pname;
+    rev = version;
+    hash = "sha256-TyCCD//b71XI28O3R0WFeRXu4H5/e0H+WF8MI3Yvvnc=";
+  };
+
+  mvnHash = "sha256-caLHQfBE5Kn351wkkFtmr7rQz9eT76H7BbTzS47dqx8=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/jive
+    install -Dm644 target/Jive-${version}-jar-with-dependencies.jar $out/share/jive/jive.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/jive --add-flags "-jar $out/share/jive/jive.jar"
+  '';
+
+  meta = with lib; {
+    description = "Administration tool for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/pogo.nix b/pkgs/applications/system/tango-controls/pogo.nix
new file mode 100644
index 000000000000..598e3086f578
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/pogo.nix
@@ -0,0 +1,65 @@
+{ fetchFromGitLab
+, lib
+, makeWrapper
+, jre
+, jdk11
+, maven
+}:
+let
+  mavenJdk11 = maven.override { jdk = jdk11; };
+in
+mavenJdk11.buildMavenPackage rec {
+  pname = "pogo";
+  version = "9.8.3";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = pname;
+    rev = version;
+    hash = "sha256-e2uZgq57Xf9b2i0ZBkijoMWjSGtmgJ+nz8NVT1qMQE4=";
+  };
+
+  postUnpack = ''
+    rm -r source/org.tango.pogo.pogo_gui/src/existingcode
+  '';
+
+  # Passing "-f fr.esrf.tango.pogo.parent/pom.xml" to "mvnParameters" is not enough - you have to "cd"
+  preBuild = ''
+    cd fr.esrf.tango.pogo.parent
+  '';
+
+  mvnFetchExtraArgs = {
+    buildPhase = ''
+      rm -r org.tango.pogo.pogo_gui/src/existingcode
+      cd fr.esrf.tango.pogo.parent
+      mvn package -Dmaven.repo.local=$out/.m2
+    '';
+  };
+
+  mvnHash = "sha256-TspWKitRfbrg6vRd6pmRAkbF0m7PqHSvcrT+wwyLzvg=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    echo "========================================="
+    find .. -name '*.jar'
+    echo "========================================="
+    mkdir -p $out/bin $out/share/pogo
+    install -Dm644 ../org.tango.pogo.pogo_gui/target/Pogo-${version}-SNAPSHOT.jar $out/share/pogo/pogo.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/pogo --add-flags "-jar $out/share/pogo/pogo.jar"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Administration tool for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/sd_notify_cmake.patch b/pkgs/applications/system/tango-controls/sd_notify_cmake.patch
index 392a12e6e973..c1f835646d93 100644
--- a/pkgs/applications/system/tango-controls/sd_notify_cmake.patch
+++ b/pkgs/applications/system/tango-controls/sd_notify_cmake.patch
@@ -1,7 +1,7 @@
-diff --git a/cppserver/database/CMakeLists.txt b/cppserver/database/CMakeLists.txt
+diff --git a/CMakeLists.txt b/CMakeLists.txt
 index 00c89fd..89ed4e1 100644
---- a/cppserver/database/CMakeLists.txt
-+++ b/cppserver/database/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
 @@ -29,8 +29,9 @@ set(ADDITIONAL_SOURCES  DataBaseUtils.cpp
                          update_starter.cpp)
  
@@ -14,10 +14,10 @@ index 00c89fd..89ed4e1 100644
  
  if (WIN32 AND (Tango_IS_STATIC OR Tango_FORCE_STATIC))
      set_target_properties(Databaseds PROPERTIES
-diff --git a/cppserver/database/main.cpp b/cppserver/database/main.cpp
+diff --git a/main.cpp b/main.cpp
 index 2d7b369..2f4686b 100644
---- a/cppserver/database/main.cpp
-+++ b/cppserver/database/main.cpp
+--- a/main.cpp
++++ b/main.cpp
 @@ -37,6 +37,7 @@
  // along with Tango.  If not, see <http://www.gnu.org/licenses/>.
  //
diff --git a/pkgs/applications/system/tango-controls/tango-access-control.nix b/pkgs/applications/system/tango-controls/tango-access-control.nix
new file mode 100644
index 000000000000..abef074fb327
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/tango-access-control.nix
@@ -0,0 +1,45 @@
+{ cmake
+, cpptango
+, fetchFromGitLab
+, lib
+, mariadb-connector-c
+, pkg-config
+, stdenv
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-access-control";
+  version = "2.20";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "TangoAccessControl";
+    rev = "TangoAccessControl-Release-${version}";
+    hash = "sha256-5LrF18o3CWveX4zoUhKB0tgIIVDXnhxL2UcYoL33r4g=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ cpptango ];
+
+  cmakeFlags = [
+    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb${stdenv.hostPlatform.extensions.sharedLibrary}"
+    "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
+    "-DMySQL_EXECUTABLE=${mariadb-connector-c}/bin/mariadb"
+    "-DCMAKE_SKIP_RPATH=ON"
+  ];
+
+  preConfigure = ''
+    cd TangoAccessControl
+  '';
+
+  meta = with lib; {
+    description = "Access control device server for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/tango-admin.nix b/pkgs/applications/system/tango-controls/tango-admin.nix
new file mode 100644
index 000000000000..1a5782ad5ee7
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/tango-admin.nix
@@ -0,0 +1,37 @@
+{ cmake
+, cpptango
+, fetchFromGitLab
+, lib
+, pkg-config
+, stdenv
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-admin";
+  version = "1.19";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "tango_admin";
+    rev = "Release_${version}";
+    hash = "sha256-ae56c+RuMT8FlnAtAs3FrtkRFCySE8w6V/cTUi4TMp8=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ cpptango ];
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+  ];
+
+  meta = with lib; {
+    description = "Admin device server for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/tango-database.nix b/pkgs/applications/system/tango-controls/tango-database.nix
new file mode 100644
index 000000000000..c4b23ab261a4
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/tango-database.nix
@@ -0,0 +1,46 @@
+{ cmake
+, cpptango
+, fetchFromGitLab
+, lib
+, mariadb-connector-c
+, pkg-config
+, stdenv
+, systemd
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-database";
+  version = "5.22";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "TangoDatabase";
+    rev = "Database-Release-${version}";
+    hash = "sha256-SibxtXL7DKQGua8VEr6hd/5sRjQUIWURIS3MxQ13Qfc=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ cpptango ] ++ lib.optional stdenv.isLinux systemd;
+
+  cmakeFlags = [
+    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb${stdenv.hostPlatform.extensions.sharedLibrary}"
+    "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
+    "-DMySQL_EXECUTABLE=${mariadb-connector-c}/bin/mariadb"
+    "-DCMAKE_SKIP_RPATH=ON"
+  ];
+
+  # To build proper systemd services for Tango, we need a way to tell when the DB service is started.
+  # This patch adds systemd support for this.
+  patches = lib.optional stdenv.isLinux ./sd_notify_cmake.patch;
+
+  meta = with lib; {
+    description = "Database server for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/tango-idl.nix b/pkgs/applications/system/tango-controls/tango-idl.nix
new file mode 100644
index 000000000000..7386fe54d540
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/tango-idl.nix
@@ -0,0 +1,35 @@
+{ cmake
+, fetchFromGitLab
+, lib
+, pkg-config
+, stdenv
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-idl";
+  version = "5.1.2";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = pname;
+    rev = version;
+    hash = "sha256-VrUftmADFvl1UaJzXT0pMvVXUqOJxlVsQg2NgP+YcU0=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  postPatch = ''
+    sed -i -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' tangoidl.pc.cmake
+  '';
+
+  meta = with lib; {
+    description = "Tango CORBA IDL file";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/tango-starter.nix b/pkgs/applications/system/tango-controls/tango-starter.nix
new file mode 100644
index 000000000000..9e86a928405d
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/tango-starter.nix
@@ -0,0 +1,37 @@
+{ cmake
+, cpptango
+, fetchFromGitLab
+, lib
+, pkg-config
+, stdenv
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-starter";
+  version = "8.1";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "starter";
+    rev = "Starter-${version}";
+    hash = "sha256-pO43OFYUcL9kePR0ixiR4GBWKJmD3xiqp7kCZUAm/Y4=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ cpptango ];
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+  ];
+
+  meta = with lib; {
+    description = "Starter device server for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/tango-test.nix b/pkgs/applications/system/tango-controls/tango-test.nix
new file mode 100644
index 000000000000..c152c5d0846f
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/tango-test.nix
@@ -0,0 +1,35 @@
+{ cmake
+, cpptango
+, fetchFromGitLab
+, lib
+, mariadb-connector-c
+, pkg-config
+, stdenv
+, systemd
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-test";
+  version = "3.8";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "TangoTest";
+    rev = version;
+    hash = "sha256-PJA0OCoqn31W9VelMz29fdVuJcq//lMbbJ/7xzbi1mw=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ cpptango ];
+
+  meta = with lib; {
+    description = "Test device server for the Tango controls system";
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
