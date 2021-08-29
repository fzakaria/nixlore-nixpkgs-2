From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/37] libudev-zero: init at 0.5.2
Date: Sun, 29 Aug 2021 17:59:48 +0000
Message-ID: <136107.patch.1e98820fff71@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/1e98820fff7135b2fc01912d1614182f284035f6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libudev-zero/default.nix        | 29 +++++++++
 .../libudev-zero/static-build-makefile.patch  | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/libraries/libudev-zero/default.nix
 create mode 100644 pkgs/development/libraries/libudev-zero/static-build-makefile.patch

diff --git a/pkgs/development/libraries/libudev-zero/default.nix b/pkgs/development/libraries/libudev-zero/default.nix
new file mode 100644
index 000000000000..08b95ba0a5ea
--- /dev/null
+++ b/pkgs/development/libraries/libudev-zero/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libudev-zero";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "illiliti";
+    repo = "libudev-zero";
+    rev = version;
+    sha256 = "10xsrak2y7biplqrs9628adwv9ac91qp0a3v4wcplw6ff8j6d5wc";
+  };
+
+  patches = lib.optional (stdenv.hostPlatform.isStatic)
+  ./static-build-makefile.patch;
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Daemonless, musl-compatible replacement for libudev";
+    license = licenses.isc;
+    homepage = "https://github.com/illiliti/libudev-zero";
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libudev-zero/static-build-makefile.patch b/pkgs/development/libraries/libudev-zero/static-build-makefile.patch
new file mode 100644
index 000000000000..0bfe85e20f74
--- /dev/null
+++ b/pkgs/development/libraries/libudev-zero/static-build-makefile.patch
@@ -0,0 +1,60 @@
+diff --color -ur a/Makefile b/Makefile
+--- a/Makefile	2021-08-24 19:30:13.431978875 +0200
++++ b/Makefile	2021-08-24 19:31:52.540742338 +0200
+@@ -5,10 +5,10 @@
+ LIBDIR = ${PREFIX}/lib
+ INCLUDEDIR = ${PREFIX}/include
+ PKGCONFIGDIR = ${LIBDIR}/pkgconfig
+-XCFLAGS = ${CPPFLAGS} ${CFLAGS} -std=c99 -fPIC -pthread -D_XOPEN_SOURCE=700 \
++XCFLAGS = ${CPPFLAGS} ${CFLAGS} -std=c99 -pthread -D_XOPEN_SOURCE=700 \
+ 		  -Wall -Wextra -Wpedantic -Wmissing-prototypes -Wstrict-prototypes \
+ 		  -Wno-unused-parameter
+-XLDFLAGS = ${LDFLAGS} -shared -Wl,-soname,libudev.so.1
++XLDFLAGS = ${LDFLAGS}
+ XARFLAGS = -rc
+ 
+ OBJ = \
+@@ -18,7 +18,7 @@
+ 	  udev_monitor.o \
+ 	  udev_enumerate.o
+ 
+-all: libudev.so.1 libudev.a
++all: libudev.a
+ 
+ .c.o:
+ 	${CC} ${XCFLAGS} -c -o $@ $<
+@@ -26,9 +26,6 @@
+ libudev.a: ${OBJ}
+ 	${AR} ${XARFLAGS} $@ ${OBJ}
+ 
+-libudev.so.1: ${OBJ}
+-	${CC} ${XCFLAGS} -o $@ ${OBJ} ${XLDFLAGS}
+-
+ libudev.pc: libudev.pc.in
+ 	libdir="${LIBDIR}"; \
+ 	if [ "$${libdir#${PREFIX}}" != "$$libdir" ]; then \
+@@ -45,22 +42,18 @@
+ 		-e 's|@VERSION@|243|g' \
+ 		libudev.pc.in > libudev.pc
+ 
+-install: libudev.so.1 libudev.a libudev.pc
++install: libudev.a libudev.pc
+ 	mkdir -p         ${DESTDIR}${INCLUDEDIR} ${DESTDIR}${LIBDIR} ${DESTDIR}${PKGCONFIGDIR}
+ 	cp -f udev.h  	 ${DESTDIR}${INCLUDEDIR}/libudev.h
+ 	cp -f libudev.a  ${DESTDIR}${LIBDIR}/libudev.a
+-	cp -f libudev.so.1 ${DESTDIR}${LIBDIR}/libudev.so.1
+-	ln -fs libudev.so.1 ${DESTDIR}${LIBDIR}/libudev.so
+ 	cp -f libudev.pc ${DESTDIR}${PKGCONFIGDIR}/libudev.pc
+ 
+ uninstall:
+ 	rm -f ${DESTDIR}${LIBDIR}/libudev.a \
+-          ${DESTDIR}${LIBDIR}/libudev.so \
+-          ${DESTDIR}${LIBDIR}/libudev.so.1 \
+           ${DESTDIR}${PKGCONFIGDIR}/libudev.pc \
+           ${DESTDIR}${INCLUDEDIR}/libudev.h
+ 
+ clean:
+-	rm -f libudev.so.1 libudev.a libudev.pc ${OBJ}
++	rm -f libudev.a libudev.pc ${OBJ}
+ 
+ .PHONY: all clean install uninstall
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61910d320e5d..87255fba4bef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22193,6 +22193,8 @@ with pkgs;
 
   eudev = callPackage ../os-specific/linux/eudev { util-linux = util-linuxMinimal; };
 
+  libudev-zero = callPackage ../development/libraries/libudev-zero { };
+
   libudev0-shim = callPackage ../os-specific/linux/libudev0-shim { };
 
   udisks1 = callPackage ../os-specific/linux/udisks/1-default.nix { };
