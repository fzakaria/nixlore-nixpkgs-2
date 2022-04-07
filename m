From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] rename: incremental -> checkpointed builds
Date: Thu, 07 Apr 2022 09:50:22 +0000
Message-ID: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/6db96122047fe7bdc1d58e201c9d161c0c479aba
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/special.md                  |  2 +-
 .../special/checkpoint-build.section.md       | 28 ++++++++
 .../special/incremental-build.section.md      | 28 --------
 pkgs/build-support/build-incremental.nix      | 67 -------------------
 pkgs/build-support/checkpoint-build.nix       | 67 +++++++++++++++++++
 pkgs/test/checkpointBuild/default.nix         | 57 ++++++++++++++++
 .../hello-additionalFile.patch                | 67 +++++++++++++++++++
 .../checkpointBuild/hello-removeFile.patch    | 67 +++++++++++++++++++
 pkgs/test/checkpointBuild/hello.patch         | 26 +++++++
 pkgs/test/default.nix                         |  2 +-
 pkgs/test/incrementalBuild/default.nix        | 57 ----------------
 .../hello-additionalFile.patch                | 67 -------------------
 .../incrementalBuild/hello-removeFile.patch   | 67 -------------------
 pkgs/test/incrementalBuild/hello.patch        | 26 -------
 pkgs/top-level/all-packages.nix               |  2 +-
 15 files changed, 315 insertions(+), 315 deletions(-)
 create mode 100644 doc/build-helpers/special/checkpoint-build.section.md
 delete mode 100644 doc/build-helpers/special/incremental-build.section.md
 delete mode 100644 pkgs/build-support/build-incremental.nix
 create mode 100644 pkgs/build-support/checkpoint-build.nix
 create mode 100644 pkgs/test/checkpointBuild/default.nix
 create mode 100644 pkgs/test/checkpointBuild/hello-additionalFile.patch
 create mode 100644 pkgs/test/checkpointBuild/hello-removeFile.patch
 create mode 100644 pkgs/test/checkpointBuild/hello.patch
 delete mode 100644 pkgs/test/incrementalBuild/default.nix
 delete mode 100644 pkgs/test/incrementalBuild/hello-additionalFile.patch
 delete mode 100644 pkgs/test/incrementalBuild/hello-removeFile.patch
 delete mode 100644 pkgs/test/incrementalBuild/hello.patch

diff --git a/doc/build-helpers/special.md b/doc/build-helpers/special.md
index baf40a261e81..265c2da92bf1 100644
--- a/doc/build-helpers/special.md
+++ b/doc/build-helpers/special.md
@@ -7,5 +7,5 @@ special/fhs-environments.section.md
 special/makesetuphook.section.md
 special/mkshell.section.md
 special/vm-tools.section.md
-special/incremental-build.section.md
+special/checkpoint-build.section.md
 ```
diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
new file mode 100644
index 000000000000..ae26d9db1a2e
--- /dev/null
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -0,0 +1,28 @@
+# pkgs.checkpointBuildTools.*  {#sec-checkpoint-build}
+
+`pkgs.checkpointBuildTools` provides a way to build derivations incrementally. It consists of two functions to make checkpoint builds using nix possible.
+
+For hermeticity, Nix derivations do not allow any state to carry over between builds, making a transparent incremental build within a derivation impossible.
+
+However, we can tell Nix explicitly what the previous build state was, by representing that previous state as a derivation output. This allows the passed build state to be used for an incremental build.
+
+To build a derivation based on build checkpoints, the following steps needs to be fullfilled:
+    * - run prepareCheckpointBuild on the desired derivation
+    *   e.G `checkpointArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);`
+    * - change something you want in the sources of the package( e.G using source override)
+    *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
+    *      src = path/to/vbox/sources;
+    *   }
+    * - use `mkCheckpointedBuild changedVBox buildOutput`
+    * enjoy shorter build times
+
+As Nix has no builtin support for the detection of the previous built derivation, a base version needs to be declared.  
+To create the outputs later used as base version for checkpoint builds, the function `pkgs.checkpointBuildTools.prepareCheckpointBuild` is used.  
+The function takes the original derivation as an argument and transforms the output to a base version for an checkpoint build build.  
+While doing so, the original output is not created and the installation phase is overwritten to produce the checkpoint artifacts.  
+
+When the built artifacts of the base version of the derivation are created, the code can be modified and changes are built using the `pkgs.checkpointBuildTools.mkCheckpointedBuild` function.  
+The `pkgs.checkpointBuildTools.mkCheckpointedBuild` function detects the changes in the code and places the output of the base version derivation within the build folder.   
+Then, the build tool is able to detect the changes and makes the decision of which parts of the derivation needs to be recompiled and produces the output, as expected in the derivation, without checkpoint build support.
+
+
diff --git a/doc/build-helpers/special/incremental-build.section.md b/doc/build-helpers/special/incremental-build.section.md
deleted file mode 100644
index f8e81ddeffc5..000000000000
--- a/doc/build-helpers/special/incremental-build.section.md
+++ /dev/null
@@ -1,28 +0,0 @@
-# pkgs.buildIncremental.*  {#sec-incremental-build}
-
-`pkgs.buildIncremental` provides a way to build derivations incrementally. It consists of two functions to make incremental builds using nix possible.
-
-For hermeticity, Nix derivations do not allow any state to carry over between builds, making a transparent incremental build within a derivation impossible.
-
-However, we can tell Nix explicitly what the previous build state was, by representing that previous state as a derivation output. This allows the passed build state to be used for an incremental build.
-
-To build a derivation incrementally, the following steps needs to be fullfilled:
-    * - run prepareIncrementalBuild on the desired derivation
-    *   e.G `incrementalBuildArtifacts = (pkgs.buildIncremental.prepareIncrementalBuild pkgs.virtualbox);`
-    * - change something you want in the sources of the package( e.G using source override)
-    *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
-    *      src = path/to/vbox/sources;
-    *   }
-    * - use `mkIncrementalBuild changedVBox buildOutput`
-    * enjoy shorter build times
-
-As Nix has no builtin support for the detection of the previous built derivation, a base version needs to be declared.  
-To create the outputs later used as base version for incremental builds, the function `pkgs.buildIncremental.prepareIncrementalBuild` is used.  
-The function takes the original derivation as an argument and transforms the output to a base version for an incremental build.  
-While doing so, the original output is not created and the installation phase is overwritten to produce the incremental build artifacts.  
-
-When the built artifacts of the base version of the derivation are created, the code can be modified and changes are built using the `pkgs.buildIncremental.mkIncrementalBuild` function.  
-The `pkgs.buildIncremental.mkIncrementalBuild` function detects the changes in the code and places the output of the base version derivation within the build folder.   
-Then, the build tool is able to detect the changes and makes the decision of which parts of the derivation needs to be recompiled and produces the output, as expected in the derivation, without incremental build support.
-
-
diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
deleted file mode 100644
index e7bbf3871069..000000000000
--- a/pkgs/build-support/build-incremental.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ pkgs }:
-rec {
-  /* Prepare a derivation for local builds.
-    *
-    * This function prepares incremental builds by provinding,
-    * containing the build output and the sources for cross checking.
-    * The build output can be used later to allow incremental builds
-    * by passing the derivation output to the `mkIncrementalBuild` function.
-    *
-    * To build a project incrementaly follow these steps:
-    * - run prepareIncrementalBuild on the desired derivation
-    *   e.G `incrementalBuildArtifacts = (pkgs.buildIncremental.prepareIncrementalBuild pkgs.virtualbox);`
-    * - change something you want in the sources of the package( e.G using source override)
-    *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
-    *      src = path/to/vbox/sources;
-    *   }
-    * - use `mkIncrementalBuild changedVBox buildOutput`
-    * - enjoy shorter build times
-  */
-  prepareIncrementalBuild = drv: drv.overrideAttrs (old: {
-    outputs = [ "out" ];
-    name = drv.name + "-incrementalBuildArtifacts";
-    # To determine differences between the state of the build directory
-    # from an earlier build and  a later one we store the state of the build
-    # directory before build, but after patch phases.
-    # This way, the same derivation can be used multiple times and only changes are detected.
-    # Additionally Removed files are handled correctly in later builds.
-    preBuild = (old.preBuild or "") + ''
-      mkdir -p $out/sources
-      cp -r ./* $out/sources/
-    '';
-
-    # After the build the build directory is copied again
-    # to get the output files.
-    # We copy the complete build folder, to take care for
-    # Build tools, building in the source directory, instead of
-    # having a build root directory, e.G the Linux kernel.
-    installPhase = ''
-      mkdir -p $out/outputs
-      cp -r ./* $out/outputs/
-    '';
-  });
-
-  /* Build a derivation incrementally based on the output generated by
-    * the `prepareIncrementalBuild function.
-    *
-    * Usage:
-    * let
-    *   incrementalBuildArtifacts = prepareIncrementalBuild drv
-    * in mkIncrementalBuild drv incrementalBuildArtifacts
-  */
-  mkIncrementalBuild = drv: previousBuildArtifacts: drv.overrideAttrs (old: {
-    # The actual incremental build phase.
-    # We compare the changed sources from a previous build with the current and create a patch
-    # Afterwards we clean the build directory to copy the previous output files (Including the sources)
-    # The source difference patch is applied to get the latest changes again to allow short build times.
-    preBuild = (old.preBuild or "") + ''
-      set +e
-      diff -ur ${previousBuildArtifacts}/sources ./ > sourceDifference.patch
-      set -e
-      shopt -s extglob dotglob
-      rm -r !("sourceDifference.patch")
-      ${pkgs.rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${previousBuildArtifacts}/outputs/* .
-      patch -p 1 -i sourceDifference.patch
-    '';
-  });
-}
diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
new file mode 100644
index 000000000000..be25ca4d04b1
--- /dev/null
+++ b/pkgs/build-support/checkpoint-build.nix
@@ -0,0 +1,67 @@
+{ pkgs }:
+rec {
+  /* Prepare a derivation for local builds.
+    *
+    * This function prepares checkpoint builds by provinding,
+    * containing the build output and the sources for cross checking.
+    * The build output can be used later to allow checkpoint builds
+    * by passing the derivation output to the `mkCheckpointBuild` function.
+    *
+    * To build a project with checkpoints follow these steps:
+    * - run prepareIncrementalBuild on the desired derivation
+    *   e.G `incrementalBuildArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);`
+    * - change something you want in the sources of the package( e.G using source override)
+    *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
+    *      src = path/to/vbox/sources;
+    *   }
+    * - use `mkCheckpointedBuild changedVBox buildOutput`
+    * - enjoy shorter build times
+  */
+  prepareCheckpointBuild = drv: drv.overrideAttrs (old: {
+    outputs = [ "out" ];
+    name = drv.name + "-checkpointArtifacts";
+    # To determine differences between the state of the build directory
+    # from an earlier build and  a later one we store the state of the build
+    # directory before build, but after patch phases.
+    # This way, the same derivation can be used multiple times and only changes are detected.
+    # Additionally Removed files are handled correctly in later builds.
+    preBuild = (old.preBuild or "") + ''
+      mkdir -p $out/sources
+      cp -r ./* $out/sources/
+    '';
+
+    # After the build the build directory is copied again
+    # to get the output files.
+    # We copy the complete build folder, to take care for
+    # Build tools, building in the source directory, instead of
+    # having a build root directory, e.G the Linux kernel.
+    installPhase = ''
+      mkdir -p $out/outputs
+      cp -r ./* $out/outputs/
+    '';
+  });
+
+  /* Build a derivation based on the checkpoint output generated by
+    * the `prepareCheckpointBuild function.
+    *
+    * Usage:
+    * let
+    *   checkpointArtifacts = prepareCheckpointBuild drv
+    * in mkCheckpointedBuild drv checkpointArtifacts
+  */
+  mkCheckpointedBuild = drv: previousBuildArtifacts: drv.overrideAttrs (old: {
+    # The actual checkpoint build phase.
+    # We compare the changed sources from a previous build with the current and create a patch
+    # Afterwards we clean the build directory to copy the previous output files (Including the sources)
+    # The source difference patch is applied to get the latest changes again to allow short build times.
+    preBuild = (old.preBuild or "") + ''
+      set +e
+      diff -ur ${previousBuildArtifacts}/sources ./ > sourceDifference.patch
+      set -e
+      shopt -s extglob dotglob
+      rm -r !("sourceDifference.patch")
+      ${pkgs.rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${previousBuildArtifacts}/outputs/* .
+      patch -p 1 -i sourceDifference.patch
+    '';
+  });
+}
diff --git a/pkgs/test/checkpointBuild/default.nix b/pkgs/test/checkpointBuild/default.nix
new file mode 100644
index 000000000000..4a59760230a6
--- /dev/null
+++ b/pkgs/test/checkpointBuild/default.nix
@@ -0,0 +1,57 @@
+{ hello, checkpointBuildTools, runCommandNoCC, texinfo, stdenv, rsync }:
+let
+  baseHelloArtifacts = checkpointBuildTools.prepareCheckpointBuild hello;
+  patchedHello = hello.overrideAttrs (old: {
+    buildInputs = [ texinfo ];
+    src = runCommandNoCC "patch-hello-src" { } ''
+      mkdir -p $out
+      cd $out
+      tar xf ${hello.src} --strip-components=1
+      patch -p1 < ${./hello.patch}
+    '';
+  });
+  checkpointBuiltHello = checkpointBuildTools.mkCheckpointedBuild patchedHello baseHelloArtifacts;
+
+  checkpointBuiltHelloWithCheck = checkpointBuiltHello.overrideAttrs (old: {
+    doCheck = true;
+    checkPhase = ''
+      echo "checking if unchanged source file is not recompiled"
+        [ "$(stat --format="%Y" lib/exitfail.o)" = "$(stat --format="%Y" ${baseHelloArtifacts}/outputs/lib/exitfail.o)" ]
+    '';
+  });
+
+  baseHelloRemoveFileArtifacts = checkpointBuildTools.prepareCheckpointBuild (hello.overrideAttrs (old: {
+    patches = [ ./hello-additionalFile.patch ];
+  }));
+
+  preparedHelloRemoveFileSrc = runCommandNoCC "patch-hello-src" { } ''
+    mkdir -p $out
+    cd $out
+    tar xf ${hello.src} --strip-components=1
+    patch -p1 < ${./hello-additionalFile.patch}
+  '';
+
+  patchedHelloRemoveFile = hello.overrideAttrs (old: {
+    buildInputs = [ texinfo ];
+    src = runCommandNoCC "patch-hello-src" { } ''
+      mkdir -p $out
+      cd $out
+      ${rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${preparedHelloRemoveFileSrc}/* .
+      patch -p1 < ${./hello-removeFile.patch}
+    '';
+  });
+
+  checkpointBuiltHelloWithRemovedFile = checkpointBuildTools.mkCheckpointedBuild patchedHelloRemoveFile baseHelloRemoveFileArtifacts;
+in
+stdenv.mkDerivation {
+  name = "patched-hello-returns-correct-output";
+  buildCommand = ''
+    touch $out
+
+    echo "testing output of hello binary"
+    [ "$(${checkpointBuiltHelloWithCheck}/bin/hello)" = "Hello, incremental world!" ]
+    echo "testing output of hello with removed file"
+    [ "$(${checkpointBuiltHelloWithRemovedFile}/bin/hello)" = "Hello, incremental world!" ]
+  '';
+}
+
diff --git a/pkgs/test/checkpointBuild/hello-additionalFile.patch b/pkgs/test/checkpointBuild/hello-additionalFile.patch
new file mode 100644
index 000000000000..345bc10ee49e
--- /dev/null
+++ b/pkgs/test/checkpointBuild/hello-additionalFile.patch
@@ -0,0 +1,67 @@
+:100644 100644 0000000 0000000 M	Makefile.in
+:000000 100644 0000000 0000000 A	src/additionalFile.c
+:100644 100644 0000000 0000000 M	src/hello.c
+:100644 100644 0000000 0000000 M	src/system.h
+
+diff --git a/Makefile.in b/Makefile.in
+index 1597d39..f63f830 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -312,7 +312,7 @@ am_lib_libhello_a_OBJECTS = lib/basename-lgpl.$(OBJEXT) \
+ 	lib/version-etc.$(OBJEXT) lib/version-etc-fsf.$(OBJEXT) \
+ 	lib/wctype-h.$(OBJEXT) lib/xmalloc.$(OBJEXT) \
+ 	lib/xalloc-die.$(OBJEXT) lib/xstriconv.$(OBJEXT) \
+-	lib/xstrndup.$(OBJEXT)
++	lib/xstrndup.$(OBJEXT) src/additionalFile.$(OBJEXT)
+ lib_libhello_a_OBJECTS = $(am_lib_libhello_a_OBJECTS)
+ am_hello_OBJECTS = src/hello.$(OBJEXT)
+ hello_OBJECTS = $(am_hello_OBJECTS)
+@@ -1842,7 +1842,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
+ 	$(am__append_4) $(am__append_5) lib/version-etc.h \
+ 	lib/version-etc.c lib/version-etc-fsf.c lib/wctype-h.c \
+ 	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c \
+-	lib/xstrndup.h lib/xstrndup.c
++	lib/xstrndup.h lib/xstrndup.c src/additionalFile.c
+ lib_libhello_a_LIBADD = $(gl_LIBOBJS)
+ lib_libhello_a_DEPENDENCIES = $(gl_LIBOBJS)
+ EXTRA_lib_libhello_a_SOURCES = lib/close.c lib/stripslash.c lib/dup2.c \
+diff --git a/src/additionalFile.c b/src/additionalFile.c
+new file mode 100644
+index 0000000..34d683d
+--- /dev/null
++++ b/src/additionalFile.c
+@@ -0,0 +1,6 @@
++#include "config.h"
++#include "system.h"
++
++int somefunc() {
++    return 0;
++}
+diff --git a/src/hello.c b/src/hello.c
+index 2e7d38e..a8e36dc 100644
+--- a/src/hello.c
++++ b/src/hello.c
+@@ -146,7 +146,11 @@ main (int argc, char *argv[])
+ #endif
+ 
+   /* Having initialized gettext, get the default message. */
+-  greeting_msg = _("Hello, world!");
++  if (somefunc() == 0) {
++    greeting_msg = _("Hello, world!");
++  } else {
++    greeting_msg = _("Hello, incremental world!");
++  }
+ 
+   /* Even exiting has subtleties.  On exit, if any writes failed, change
+      the exit status.  The /dev/full device on GNU/Linux can be used for
+diff --git a/src/system.h b/src/system.h
+index d39cdb9..dc425d2 100644
+--- a/src/system.h
++++ b/src/system.h
+@@ -59,4 +59,6 @@
+     } \
+   while (0)
+ 
++int somefunc();
++
+ #endif /* HELLO_SYSTEM_H */
diff --git a/pkgs/test/checkpointBuild/hello-removeFile.patch b/pkgs/test/checkpointBuild/hello-removeFile.patch
new file mode 100644
index 000000000000..2939790dabce
--- /dev/null
+++ b/pkgs/test/checkpointBuild/hello-removeFile.patch
@@ -0,0 +1,67 @@
+:100644 100644 0000000 0000000 M	Makefile.in
+:100644 000000 0000000 0000000 D	src/additionalFile.c
+:100644 100644 0000000 0000000 M	src/hello.c
+:100755 100755 0000000 0000000 M	tests/hello-1
+
+diff --git a/Makefile.in b/Makefile.in
+index f63f830..1597d39 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -312,7 +312,7 @@ am_lib_libhello_a_OBJECTS = lib/basename-lgpl.$(OBJEXT) \
+ 	lib/version-etc.$(OBJEXT) lib/version-etc-fsf.$(OBJEXT) \
+ 	lib/wctype-h.$(OBJEXT) lib/xmalloc.$(OBJEXT) \
+ 	lib/xalloc-die.$(OBJEXT) lib/xstriconv.$(OBJEXT) \
+-	lib/xstrndup.$(OBJEXT) src/additionalFile.$(OBJEXT)
++	lib/xstrndup.$(OBJEXT)
+ lib_libhello_a_OBJECTS = $(am_lib_libhello_a_OBJECTS)
+ am_hello_OBJECTS = src/hello.$(OBJEXT)
+ hello_OBJECTS = $(am_hello_OBJECTS)
+@@ -1842,7 +1842,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
+ 	$(am__append_4) $(am__append_5) lib/version-etc.h \
+ 	lib/version-etc.c lib/version-etc-fsf.c lib/wctype-h.c \
+ 	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c \
+-	lib/xstrndup.h lib/xstrndup.c src/additionalFile.c
++	lib/xstrndup.h lib/xstrndup.c
+ lib_libhello_a_LIBADD = $(gl_LIBOBJS)
+ lib_libhello_a_DEPENDENCIES = $(gl_LIBOBJS)
+ EXTRA_lib_libhello_a_SOURCES = lib/close.c lib/stripslash.c lib/dup2.c \
+diff --git a/src/additionalFile.c b/src/additionalFile.c
+deleted file mode 100644
+index 34d683d..0000000
+--- a/src/additionalFile.c
++++ /dev/null
+@@ -1,6 +0,0 @@
+-#include "config.h"
+-#include "system.h"
+-
+-int somefunc() {
+-    return 0;
+-}
+diff --git a/src/hello.c b/src/hello.c
+index a8e36dc..53722d9 100644
+--- a/src/hello.c
++++ b/src/hello.c
+@@ -126,6 +126,10 @@ parse_options (int argc, char *argv[], const char **greeting_msg)
+     }
+ }
+ 
++int somefunc() {
++    return 1;
++}
++
+ int
+ main (int argc, char *argv[])
+ {
+diff --git a/tests/hello-1 b/tests/hello-1
+index 96ffef8..f0b9f8d 100755
+--- a/tests/hello-1
++++ b/tests/hello-1
+@@ -21,7 +21,7 @@ export LANGUAGE LC_ALL LC_MESSAGES LANG
+ 
+ tmpfiles="hello-test1.ok"
+ cat <<EOF > hello-test1.ok
+-Hello, world!
++Hello, incremental world!
+ EOF
+ 
+ tmpfiles="$tmpfiles hello-test1.out"
diff --git a/pkgs/test/checkpointBuild/hello.patch b/pkgs/test/checkpointBuild/hello.patch
new file mode 100644
index 000000000000..3d0d50c2f20e
--- /dev/null
+++ b/pkgs/test/checkpointBuild/hello.patch
@@ -0,0 +1,26 @@
+diff --git a/src/hello.c b/src/hello.c
+index 182303c..453962f 100644
+--- a/src/hello.c
++++ b/src/hello.c
+@@ -57,7 +57,7 @@ main (int argc, char *argv[])
+ #endif
+ 
+   /* Having initialized gettext, get the default message. */
+-  greeting_msg = _("Hello, world!");
++  greeting_msg = _("Hello, incremental world!");
+ 
+   /* Even exiting has subtleties.  On exit, if any writes failed, change
+      the exit status.  The /dev/full device on GNU/Linux can be used for
+diff --git a/tests/hello-1 b/tests/hello-1
+index 3b7a815..e15fa95 100755
+--- a/tests/hello-1
++++ b/tests/hello-1
+@@ -21,7 +21,7 @@ export LANGUAGE LC_ALL LC_MESSAGES LANG
+ 
+ tmpfiles="hello-test1.ok"
+ cat <<EOF > hello-test1.ok
+-Hello, world!
++Hello, incremental world!
+ EOF
+ 
+ tmpfiles="$tmpfiles hello-test1.out"
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 8ca6c4faf56e..c23814747b41 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -113,7 +113,7 @@ with pkgs;
 
   install-shell-files = callPackage ./install-shell-files {};
 
-  incremental-build = callPackage ./incrementalBuild {};
+  checkpoint-build = callPackage ./checkpointBuild {};
 
   kernel-config = callPackage ./kernel.nix {};
 
diff --git a/pkgs/test/incrementalBuild/default.nix b/pkgs/test/incrementalBuild/default.nix
deleted file mode 100644
index b962befbfbac..000000000000
--- a/pkgs/test/incrementalBuild/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ hello, incrementalBuildTools, runCommandNoCC, texinfo, stdenv, rsync }:
-let
-  baseHelloArtifacts = incrementalBuildTools.prepareIncrementalBuild hello;
-  patchedHello = hello.overrideAttrs (old: {
-    buildInputs = [ texinfo ];
-    src = runCommandNoCC "patch-hello-src" { } ''
-      mkdir -p $out
-      cd $out
-      tar xf ${hello.src} --strip-components=1
-      patch -p1 < ${./hello.patch}
-    '';
-  });
-  incrementalBuiltHello = incrementalBuildTools.mkIncrementalBuild patchedHello baseHelloArtifacts;
-
-  incrementalBuiltHelloWithCheck = incrementalBuiltHello.overrideAttrs (old: {
-    doCheck = true;
-    checkPhase = ''
-      echo "checking if unchanged source file is not recompiled"
-        [ "$(stat --format="%Y" lib/exitfail.o)" = "$(stat --format="%Y" ${baseHelloArtifacts}/outputs/lib/exitfail.o)" ]
-    '';
-  });
-
-  baseHelloRemoveFileArtifacts = incrementalBuildTools.prepareIncrementalBuild (hello.overrideAttrs (old: {
-    patches = [ ./hello-additionalFile.patch ];
-  }));
-
-  preparedHelloRemoveFileSrc = runCommandNoCC "patch-hello-src" { } ''
-    mkdir -p $out
-    cd $out
-    tar xf ${hello.src} --strip-components=1
-    patch -p1 < ${./hello-additionalFile.patch}
-  '';
-
-  patchedHelloRemoveFile = hello.overrideAttrs (old: {
-    buildInputs = [ texinfo ];
-    src = runCommandNoCC "patch-hello-src" { } ''
-      mkdir -p $out
-      cd $out
-      ${rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${preparedHelloRemoveFileSrc}/* .
-      patch -p1 < ${./hello-removeFile.patch}
-    '';
-  });
-
-  incrementalBuiltHelloWithRemovedFile = incrementalBuildTools.mkIncrementalBuild patchedHelloRemoveFile baseHelloRemoveFileArtifacts;
-in
-stdenv.mkDerivation {
-  name = "patched-hello-returns-correct-output";
-  buildCommand = ''
-    touch $out
-
-    echo "testing output of hello binary"
-    [ "$(${incrementalBuiltHelloWithCheck}/bin/hello)" = "Hello, incremental world!" ]
-    echo "testing output of hello with removed file"
-    [ "$(${incrementalBuiltHelloWithRemovedFile}/bin/hello)" = "Hello, incremental world!" ]
-  '';
-}
-
diff --git a/pkgs/test/incrementalBuild/hello-additionalFile.patch b/pkgs/test/incrementalBuild/hello-additionalFile.patch
deleted file mode 100644
index 345bc10ee49e..000000000000
--- a/pkgs/test/incrementalBuild/hello-additionalFile.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-:100644 100644 0000000 0000000 M	Makefile.in
-:000000 100644 0000000 0000000 A	src/additionalFile.c
-:100644 100644 0000000 0000000 M	src/hello.c
-:100644 100644 0000000 0000000 M	src/system.h
-
-diff --git a/Makefile.in b/Makefile.in
-index 1597d39..f63f830 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -312,7 +312,7 @@ am_lib_libhello_a_OBJECTS = lib/basename-lgpl.$(OBJEXT) \
- 	lib/version-etc.$(OBJEXT) lib/version-etc-fsf.$(OBJEXT) \
- 	lib/wctype-h.$(OBJEXT) lib/xmalloc.$(OBJEXT) \
- 	lib/xalloc-die.$(OBJEXT) lib/xstriconv.$(OBJEXT) \
--	lib/xstrndup.$(OBJEXT)
-+	lib/xstrndup.$(OBJEXT) src/additionalFile.$(OBJEXT)
- lib_libhello_a_OBJECTS = $(am_lib_libhello_a_OBJECTS)
- am_hello_OBJECTS = src/hello.$(OBJEXT)
- hello_OBJECTS = $(am_hello_OBJECTS)
-@@ -1842,7 +1842,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
- 	$(am__append_4) $(am__append_5) lib/version-etc.h \
- 	lib/version-etc.c lib/version-etc-fsf.c lib/wctype-h.c \
- 	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c \
--	lib/xstrndup.h lib/xstrndup.c
-+	lib/xstrndup.h lib/xstrndup.c src/additionalFile.c
- lib_libhello_a_LIBADD = $(gl_LIBOBJS)
- lib_libhello_a_DEPENDENCIES = $(gl_LIBOBJS)
- EXTRA_lib_libhello_a_SOURCES = lib/close.c lib/stripslash.c lib/dup2.c \
-diff --git a/src/additionalFile.c b/src/additionalFile.c
-new file mode 100644
-index 0000000..34d683d
---- /dev/null
-+++ b/src/additionalFile.c
-@@ -0,0 +1,6 @@
-+#include "config.h"
-+#include "system.h"
-+
-+int somefunc() {
-+    return 0;
-+}
-diff --git a/src/hello.c b/src/hello.c
-index 2e7d38e..a8e36dc 100644
---- a/src/hello.c
-+++ b/src/hello.c
-@@ -146,7 +146,11 @@ main (int argc, char *argv[])
- #endif
- 
-   /* Having initialized gettext, get the default message. */
--  greeting_msg = _("Hello, world!");
-+  if (somefunc() == 0) {
-+    greeting_msg = _("Hello, world!");
-+  } else {
-+    greeting_msg = _("Hello, incremental world!");
-+  }
- 
-   /* Even exiting has subtleties.  On exit, if any writes failed, change
-      the exit status.  The /dev/full device on GNU/Linux can be used for
-diff --git a/src/system.h b/src/system.h
-index d39cdb9..dc425d2 100644
---- a/src/system.h
-+++ b/src/system.h
-@@ -59,4 +59,6 @@
-     } \
-   while (0)
- 
-+int somefunc();
-+
- #endif /* HELLO_SYSTEM_H */
diff --git a/pkgs/test/incrementalBuild/hello-removeFile.patch b/pkgs/test/incrementalBuild/hello-removeFile.patch
deleted file mode 100644
index 2939790dabce..000000000000
--- a/pkgs/test/incrementalBuild/hello-removeFile.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-:100644 100644 0000000 0000000 M	Makefile.in
-:100644 000000 0000000 0000000 D	src/additionalFile.c
-:100644 100644 0000000 0000000 M	src/hello.c
-:100755 100755 0000000 0000000 M	tests/hello-1
-
-diff --git a/Makefile.in b/Makefile.in
-index f63f830..1597d39 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -312,7 +312,7 @@ am_lib_libhello_a_OBJECTS = lib/basename-lgpl.$(OBJEXT) \
- 	lib/version-etc.$(OBJEXT) lib/version-etc-fsf.$(OBJEXT) \
- 	lib/wctype-h.$(OBJEXT) lib/xmalloc.$(OBJEXT) \
- 	lib/xalloc-die.$(OBJEXT) lib/xstriconv.$(OBJEXT) \
--	lib/xstrndup.$(OBJEXT) src/additionalFile.$(OBJEXT)
-+	lib/xstrndup.$(OBJEXT)
- lib_libhello_a_OBJECTS = $(am_lib_libhello_a_OBJECTS)
- am_hello_OBJECTS = src/hello.$(OBJEXT)
- hello_OBJECTS = $(am_hello_OBJECTS)
-@@ -1842,7 +1842,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
- 	$(am__append_4) $(am__append_5) lib/version-etc.h \
- 	lib/version-etc.c lib/version-etc-fsf.c lib/wctype-h.c \
- 	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c \
--	lib/xstrndup.h lib/xstrndup.c src/additionalFile.c
-+	lib/xstrndup.h lib/xstrndup.c
- lib_libhello_a_LIBADD = $(gl_LIBOBJS)
- lib_libhello_a_DEPENDENCIES = $(gl_LIBOBJS)
- EXTRA_lib_libhello_a_SOURCES = lib/close.c lib/stripslash.c lib/dup2.c \
-diff --git a/src/additionalFile.c b/src/additionalFile.c
-deleted file mode 100644
-index 34d683d..0000000
---- a/src/additionalFile.c
-+++ /dev/null
-@@ -1,6 +0,0 @@
--#include "config.h"
--#include "system.h"
--
--int somefunc() {
--    return 0;
--}
-diff --git a/src/hello.c b/src/hello.c
-index a8e36dc..53722d9 100644
---- a/src/hello.c
-+++ b/src/hello.c
-@@ -126,6 +126,10 @@ parse_options (int argc, char *argv[], const char **greeting_msg)
-     }
- }
- 
-+int somefunc() {
-+    return 1;
-+}
-+
- int
- main (int argc, char *argv[])
- {
-diff --git a/tests/hello-1 b/tests/hello-1
-index 96ffef8..f0b9f8d 100755
---- a/tests/hello-1
-+++ b/tests/hello-1
-@@ -21,7 +21,7 @@ export LANGUAGE LC_ALL LC_MESSAGES LANG
- 
- tmpfiles="hello-test1.ok"
- cat <<EOF > hello-test1.ok
--Hello, world!
-+Hello, incremental world!
- EOF
- 
- tmpfiles="$tmpfiles hello-test1.out"
diff --git a/pkgs/test/incrementalBuild/hello.patch b/pkgs/test/incrementalBuild/hello.patch
deleted file mode 100644
index 3d0d50c2f20e..000000000000
--- a/pkgs/test/incrementalBuild/hello.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/hello.c b/src/hello.c
-index 182303c..453962f 100644
---- a/src/hello.c
-+++ b/src/hello.c
-@@ -57,7 +57,7 @@ main (int argc, char *argv[])
- #endif
- 
-   /* Having initialized gettext, get the default message. */
--  greeting_msg = _("Hello, world!");
-+  greeting_msg = _("Hello, incremental world!");
- 
-   /* Even exiting has subtleties.  On exit, if any writes failed, change
-      the exit status.  The /dev/full device on GNU/Linux can be used for
-diff --git a/tests/hello-1 b/tests/hello-1
-index 3b7a815..e15fa95 100755
---- a/tests/hello-1
-+++ b/tests/hello-1
-@@ -21,7 +21,7 @@ export LANGUAGE LC_ALL LC_MESSAGES LANG
- 
- tmpfiles="hello-test1.ok"
- cat <<EOF > hello-test1.ok
--Hello, world!
-+Hello, incremental world!
- EOF
- 
- tmpfiles="$tmpfiles hello-test1.out"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ad119789512..d2b9581e4b15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -429,7 +429,7 @@ with pkgs;
 
   camunda-modeler = callPackage ../applications/misc/camunda-modeler { };
 
-  incrementalBuildTools = callPackage ../build-support/build-incremental.nix {};
+  checkpointBuildTools = callPackage ../build-support/checkpoint-build.nix {};
 
   caroline = callPackage ../development/libraries/caroline { };
 
