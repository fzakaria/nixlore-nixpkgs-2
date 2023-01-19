From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libppd: init at 2.0b2
Date: Thu, 19 Jan 2023 17:17:47 +0000
Message-ID: <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/a8739a127360ded9502a58ee8b778c06a0db1f2e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/libppd-libc-compat.patch | 13 +++++
 pkgs/misc/cups/libppd-zlib.patch        | 25 +++++++++
 pkgs/misc/cups/libppd.nix               | 68 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 4 files changed, 108 insertions(+)
 create mode 100644 pkgs/misc/cups/libppd-libc-compat.patch
 create mode 100644 pkgs/misc/cups/libppd-zlib.patch
 create mode 100644 pkgs/misc/cups/libppd.nix

diff --git a/pkgs/misc/cups/libppd-libc-compat.patch b/pkgs/misc/cups/libppd-libc-compat.patch
new file mode 100644
index 000000000000..fd38fda74904
--- /dev/null
+++ b/pkgs/misc/cups/libppd-libc-compat.patch
@@ -0,0 +1,13 @@
+--- result/ppd/ppd-collection.cxx	1970-01-01 01:00:01.000000000 +0100
++++ mod/ppd/ppd-collection.cxx	2023-02-11 00:16:33.057044216 +0100
+@@ -24,6 +24,10 @@
+ #include "array-private.h"
+ #include <regex.h>
+ #include <sys/wait.h>
++#include <signal.h>
++#include <libgen.h>
++
++extern char **environ;
+ 
+ 
+ //
diff --git a/pkgs/misc/cups/libppd-zlib.patch b/pkgs/misc/cups/libppd-zlib.patch
new file mode 100644
index 000000000000..104a34b8c689
--- /dev/null
+++ b/pkgs/misc/cups/libppd-zlib.patch
@@ -0,0 +1,25 @@
+--- a/Makefile.am	1970-01-01 01:00:01.000000000 +0100
++++ b/Makefile.am	2023-02-11 00:18:59.837436258 +0100
+@@ -117,9 +117,11 @@
+ 	$(pkgppdinclude_DATA) \
+ 	$(pkgppddefs_DATA)
+ libppd_la_LIBADD = \
++	$(ZLIB_LIBS) \
+ 	$(LIBCUPSFILTERS_LIBS) \
+ 	$(CUPS_LIBS)
+ libppd_la_CFLAGS = \
++	$(ZLIB_CFLAGS) \
+ 	$(LIBCUPSFILTERS_CFLAGS) \
+ 	$(CUPS_CFLAGS)
+ libppd_la_LDFLAGS = \
+--- a/configure.ac	1970-01-01 01:00:01.000000000 +0100
++++ b/configure.ac	2023-02-11 00:19:48.327581295 +0100
+@@ -124,6 +124,8 @@
+ # ========================
+ PKG_CHECK_MODULES([LIBCUPSFILTERS], [libcupsfilters])
+ 
++PKG_CHECK_MODULES([ZLIB], [zlib])
++
+ # =======================================================
+ # Check for whether we want to install the ppdc utilities
+ # =======================================================
diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
new file mode 100644
index 000000000000..9e161738c4cf
--- /dev/null
+++ b/pkgs/misc/cups/libppd.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, cups
+, libcupsfilters
+, ghostscript
+, pkg-config
+, poppler_utils
+, mupdf
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libppd";
+  version = "2.0b2";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "libppd";
+    rev = version;
+    hash = "sha256-4KRJfzK/xeWlXmhUOlvGHsMmKqF6R4e5BiIA+h2UTII=";
+  };
+
+  configureFlags = [
+    "--with-mutool-path=${lib.getBin mupdf}/bin/mutool"
+    "--with-pdftops=pdftops"
+    "--with-pdftops-path=${lib.getBin poppler_utils}/bin/pdftops"
+    "--with-gs-path=${lib.getBin ghostscript}/bin/gs"
+    "--with-pdftocairo-path=${lib.getBin poppler_utils}/bin/pdftocairo"
+    "--with-ippfind-path=${lib.getBin cups}/bin/ippfind"
+    "--disable-acroread"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ];
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [
+    cups
+    ghostscript
+    poppler_utils
+    mupdf
+    libcupsfilters
+    zlib
+  ];
+
+  # Fix missing includes on darwin
+  patches = lib.optionals (stdenv.hostPlatform.libc != "glibc") [
+    ./libppd-libc-compat.patch
+    ./libppd-zlib.patch
+  ];
+
+  postInstall = ''
+    rmdir $out/bin
+  '';
+
+  meta =
+    let homepage = "https://github.com/OpenPrinting/libppd";
+    in with lib; {
+      description = "Legacy support library for PPD files";
+      inherit homepage;
+      changelog = "${homepage}/releases/tag/${version}";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ tmarkus ];
+      platforms = platforms.unix;
+    };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1ca99142562..dfdfbfa7ad39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37391,6 +37391,8 @@ with pkgs;
 
   libcupsfilters = callPackage ../misc/cups/libcupsfilters.nix { };
 
+  libppd = callPackage ../misc/cups/libppd.nix { };
+
   cups-pk-helper = callPackage ../misc/cups/cups-pk-helper.nix { };
 
   cups-kyocera = callPackage ../misc/cups/drivers/kyocera {};
