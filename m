From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tango-controls: init at 9.4.2
Date: Tue, 08 Aug 2023 12:45:27 +0000
Message-ID: <247936.patch.cf37452fc59b@nixpkgs.nixlore.dev>
In-Reply-To: <247936@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936/commits/cf37452fc59be98b40947c6903c4d16a8069730a
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/tango-controls/default.nix         | 104 ++++++++++++++++++
 .../tango-controls/sd_notify_cmake.patch      |  36 ++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 142 insertions(+)
 create mode 100644 pkgs/applications/system/tango-controls/default.nix
 create mode 100644 pkgs/applications/system/tango-controls/sd_notify_cmake.patch

diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
new file mode 100644
index 000000000000..050e1502477f
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/default.nix
@@ -0,0 +1,104 @@
+{ cmake
+, cppzmq
+, doxygen
+, fetchurl
+, graphviz
+, lib
+, libjpeg_turbo
+, libsodium
+, mariadb-connector-c
+, openjdk11
+, pkg-config
+, python3
+, stdenv
+, systemd
+, zeromq
+, zlib
+}:
+let
+  # omniorb is in nixpkgs, but tango doesn't support the latest version
+  omniorb_4_2 = stdenv.mkDerivation rec {
+    pname = "omniorb";
+    version = "4.2.5";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${version}/omniORB-${version}.tar.bz2";
+      sha256 = "1fvkw3pn9i2312n4k3d4s7892m91jynl8g1v2z0j8k1gzfczjp7h";
+    };
+
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ python3 ];
+
+    enableParallelBuilding = true;
+    hardeningDisable = [ "format" ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "tango-controls";
+  version = "9.4.2";
+
+  src = fetchurl {
+    url = "https://gitlab.com/api/v4/projects/24125890/packages/generic/TangoSourceDistribution/${version}/tango-${version}.tar.gz";
+    hash = "sha256-3KQYBNd450gBRqJBa0SHXWXIADfpdNPeBLskXGTPqBY=";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [
+    zlib
+    omniorb_4_2
+    zeromq
+    cppzmq
+    libjpeg_turbo
+    mariadb-connector-c
+    libsodium
+    doxygen
+    # needed for the docs
+    graphviz
+    systemd
+  ];
+  propagatedBuildInputs = [ omniorb_4_2 cppzmq zeromq libjpeg_turbo ];
+
+  cmakeFlags = [
+    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb.so"
+    "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
+    "-DMySQL_EXECUTABLE=${mariadb-connector-c}/bin/mariadb"
+    "-DCMAKE_VERBOSE_MAKEFILE=TRUE"
+    "-DCMAKE_SKIP_RPATH=ON"
+    "-DTSD_TAC=ON"
+    "-DTSD_JAVA_PATH=${openjdk11}"
+  ];
+
+  patches = [
+    # To build proper systemd services for Tango, we need a way to tell when the DB service is started.
+    # This patch adds systemd support for this.
+    ./sd_notify_cmake.patch
+  ];
+
+  postPatch = ''
+    sed -i -e 's#Requires: libzmq#Requires: libzmq cppzmq#' -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' lib/cpp/tango.pc.cmake
+    sed -i -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' lib/idl/tangoidl.pc.cmake
+  '';
+
+  # Make sql migration scripts executable from anywhere (don't depend on relative paths)
+  postInstall = ''
+    mkdir -p $out/share/sql
+    for fn in cppserver/database/*sql; do
+      sed -e "s#^source #source $out/share/sql/#" "$fn" > $out/share/sql/$(basename "$fn")
+    done
+  '';
+
+  meta = with lib; {
+    description = "Open Source solution for SCADA and DCS";
+    longDescription = ''
+      Tango Controls is a toolkit for connecting hardware and software together. It is a mature software which is used by tens of sites to run highly complicated accelerator complexes and experiments 24 hours a day. It is free and Open Source. It is ideal for small and large installations. It provides full support for 3 programming languages - C++, Python and Java.
+    '';
+    homepage = "https://www.tango-controls.org";
+    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/main/RELEASE_NOTES.md";
+    downloadPage = "https://gitlab.com/tango-controls/TangoSourceDistribution/-/releases";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/applications/system/tango-controls/sd_notify_cmake.patch b/pkgs/applications/system/tango-controls/sd_notify_cmake.patch
new file mode 100644
index 000000000000..392a12e6e973
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/sd_notify_cmake.patch
@@ -0,0 +1,36 @@
+diff --git a/cppserver/database/CMakeLists.txt b/cppserver/database/CMakeLists.txt
+index 00c89fd..89ed4e1 100644
+--- a/cppserver/database/CMakeLists.txt
++++ b/cppserver/database/CMakeLists.txt
+@@ -29,8 +29,9 @@ set(ADDITIONAL_SOURCES  DataBaseUtils.cpp
+                         update_starter.cpp)
+ 
+ add_executable(Databaseds ${SOURCES} ${ADDITIONAL_SOURCES})
+-target_include_directories(Databaseds PUBLIC ${CMAKE_CURRENT_BINARY_DIR})
+-target_link_libraries(Databaseds PUBLIC Tango::Tango MySQL::MySQL)
++pkg_check_modules(SYSTEMD libsystemd REQUIRED)
++target_include_directories(Databaseds PUBLIC ${CMAKE_CURRENT_BINARY_DIR} ${SYSTEMD_INCLUDE_DIRS})
++target_link_libraries(Databaseds PUBLIC Tango::Tango MySQL::MySQL ${SYSTEMD_LIBRARIES})
+ 
+ if (WIN32 AND (Tango_IS_STATIC OR Tango_FORCE_STATIC))
+     set_target_properties(Databaseds PROPERTIES
+diff --git a/cppserver/database/main.cpp b/cppserver/database/main.cpp
+index 2d7b369..2f4686b 100644
+--- a/cppserver/database/main.cpp
++++ b/cppserver/database/main.cpp
+@@ -37,6 +37,7 @@
+ // along with Tango.  If not, see <http://www.gnu.org/licenses/>.
+ //
+ 
++#include <systemd/sd-daemon.h>
+ #include <tango/tango.h>
+ #include "DataBase.h"
+ #include "Logging.h"
+@@ -336,6 +337,7 @@ int main(int argc,char *argv[])
+ //
+ 
+ 		TANGO_LOG << "Ready to accept request" << std::endl;
++		sd_notify(0, "READY=1");
+ 		(tango_util->get_orb())->run();
+ 	}
+ 	catch (std::bad_alloc&)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2639afba28ae..56882f955bf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1936,6 +1936,8 @@ with pkgs;
 
   tailwindcss = callPackage ../development/tools/tailwindcss { };
 
+  tango-controls = callPackage ../applications/system/tango-controls { };
+
   tauon = callPackage ../applications/audio/tauon { };
 
   tere = callPackage ../tools/misc/tere { };
