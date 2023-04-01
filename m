From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] geogram: Fix library path in generated pkg-config file
Date: Sat, 01 Apr 2023 19:08:41 +0000
Message-ID: <224262.patch.59224ca8e58f@nixpkgs.nixlore.dev>
In-Reply-To: <224262@nixpkgs.nixlore.dev>
References: <224262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224262/commits/59224ca8e58f57bf93bcc3a46cd1062d1532a97b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-cmake-install-destination.patch       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/libraries/geogram/fix-cmake-install-destination.patch b/pkgs/development/libraries/geogram/fix-cmake-install-destination.patch
index 1dba488e8de3..b81ff4448d5e 100644
--- a/pkgs/development/libraries/geogram/fix-cmake-install-destination.patch
+++ b/pkgs/development/libraries/geogram/fix-cmake-install-destination.patch
@@ -90,3 +90,22 @@
 +  install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/devkit-internal/html DESTINATION ${CMAKE_INSTALL_DOCDIR}/devkit COMPONENT doc-devkit-internal OPTIONAL)
  
  endif()
+--- a/src/lib/geogram/geogram.pc.in	2023-03-03 16:08:49.000000000 +0100
++++ b/src/lib/geogram/geogram.pc.in	2023-04-14 14:25:52.323499268 +0200
+@@ -1,13 +1,12 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-exec_prefix=${prefix}
+-includedir=${prefix}/include/@VORPALINE_INCLUDE_SUBPATH@
+-libdir=${exec_prefix}/lib@LIB_SUFFIX@
++includedir=@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_LIBDIR@
+ 
+ Name: geogram
+ Description: fast, simple and easy-to-use primitives for geometric programming
+ Version: @VORPALINE_VERSION@
+ URL: http://alice.loria.fr/software/geogram
+-Requires.private: 
++Requires.private: zlib
+ Libs: -L${libdir} -Wl,-rpath ${libdir} -lgeogram
+ Libs.private: 
+ Cflags: -I${includedir}
