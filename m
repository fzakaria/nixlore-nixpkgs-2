From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] rPackages.rhdf5: fix build
Date: Thu, 16 Mar 2023 21:23:27 +0000
Message-ID: <221546.patch.14db22f86827@nixpkgs.nixlore.dev>
In-Reply-To: <221546@nixpkgs.nixlore.dev>
References: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546/commits/14db22f86827277db0c973d665e0272c627b77c7
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use nixpkgs provided hdf5 instead of vendored library
---
 pkgs/development/r-modules/default.nix        |  3 ++
 .../development/r-modules/patches/rhdf5.patch | 46 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/r-modules/patches/rhdf5.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d89a788b5f12..289bc4190daa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1328,6 +1328,9 @@ let
       propagatedBuildInputs = with pkgs; attrs.propagatedBuildInputs ++ [ (hdf5-blosc.override {hdf5 = hdf5_1_10;}) ];
       patches = [ ./patches/rhdf5filters.patch ];
     });
+
+    rhdf5= old.rhdf5.overrideAttrs (attrs: {
+      patches = [ ./patches/rhdf5.patch ];
     });
   };
 in
diff --git a/pkgs/development/r-modules/patches/rhdf5.patch b/pkgs/development/r-modules/patches/rhdf5.patch
new file mode 100644
index 000000000000..eb2f28d01876
--- /dev/null
+++ b/pkgs/development/r-modules/patches/rhdf5.patch
@@ -0,0 +1,46 @@
+diff --git a/src/Makevars b/src/Makevars
+index 713b44c..704ac17 100644
+--- a/src/Makevars
++++ b/src/Makevars
+@@ -1,5 +1,5 @@
+ RHDF5_LIBS = $(shell "$(R_HOME)/bin${R_ARCH_BIN}/Rscript" -e 'Rhdf5lib::pkgconfig("PKG_C_LIBS")')
+-PKG_LIBS = $(RHDF5_LIBS)
++PKG_LIBS = $(RHDF5_LIBS) -lhdf5
+ 
+ #PKG_CFLAGS = -Wall
+ 
+diff --git a/src/h5testLock.c b/src/h5testLock.c
+index b326444..5d58b4a 100644
+--- a/src/h5testLock.c
++++ b/src/h5testLock.c
+@@ -8,16 +8,16 @@ SEXP _h5fileLock(SEXP _file_name) {
+   int lk = -1;
+ 
+   /* create the temporary file */
+-  fd = HDopen(file_name, O_RDWR | O_CREAT | O_TRUNC, 0666);
++  fd = open(file_name, O_RDWR | O_CREAT | O_TRUNC, 0666);
+ 
+   /* try to lock file */
+-  lk = HDflock(fd, LOCK_EX | LOCK_NB);
++  lk = flock(fd, LOCK_EX | LOCK_NB);
+   
+   /* unlock so we can remove */
+-  HDflock(fd, LOCK_UN);
++  flock(fd, LOCK_UN);
+   
+   /* close */
+-  HDclose(fd);
++  close(fd);
+   
+   /* return value of lock attempt */
+   PROTECT(Rval = allocVector(INTSXP, 1));
+diff --git a/src/h5testLock.h b/src/h5testLock.h
+index 2c1c5e4..660c747 100644
+--- a/src/h5testLock.h
++++ b/src/h5testLock.h
+@@ -1,5 +1,4 @@
+ #include <fcntl.h>
+ #include "myhdf5.h"
+-#include <H5private.h>
+ 
+ SEXP _h5fileLock();
