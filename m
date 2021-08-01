From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] libssp: Init
Date: Sun, 01 Aug 2021 18:21:29 +0000
Message-ID: <132343.patch.eafee3fb2b4f@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/eafee3fb2b4fbab6df20547d3b8b21a6f00fe83f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-ng/11/default.nix           |  5 +++
 .../compilers/gcc-ng/11/libssp/default.nix    | 40 +++++++++++++++++++
 .../gcc-ng/11/libssp/fix-include-dir.patch    | 13 ++++++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc-ng/11/libssp/default.nix
 create mode 100644 pkgs/development/compilers/gcc-ng/11/libssp/fix-include-dir.patch

diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
index 627310457729..948ca11286ef 100644
--- a/pkgs/development/compilers/gcc-ng/11/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/default.nix
@@ -163,6 +163,11 @@ let
       stdenv = overrideCC stdenv buildGccTools.gccNoLibatomic;
     };
 
+    libssp = callPackage ./libssp {
+      # TODO should libssp be built before or after libc?
+      stdenv = overrideCC stdenv buildGccTools.gccNoLibatomic;
+    };
+
     libgfortran = callPackage ./libgfortran { };
 
     libstdcxx = callPackage ./libstdcxx {
diff --git a/pkgs/development/compilers/gcc-ng/11/libssp/default.nix b/pkgs/development/compilers/gcc-ng/11/libssp/default.nix
new file mode 100644
index 000000000000..5cc16d3a2ffa
--- /dev/null
+++ b/pkgs/development/compilers/gcc-ng/11/libssp/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv
+, gcc_src, version
+, autoreconfHook269
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libssp";
+  inherit version;
+
+  src = gcc_src;
+
+  patches = [
+    ./fix-include-dir.patch
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook269 ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    sourceRoot=$(readlink -e "./${pname}")
+    cd $sourceRoot
+
+    sed -i \
+      -e 's/AM_ENABLE_MULTILIB(/AM_ENABLE_MULTILIB(NOPE/' \
+      configure.ac
+  '';
+
+  configurePlatforms = [ "build" "host" ];
+  configureFlags = [
+    "--disable-dependency-tracking"
+    "--with-toolexeclibdir=${builtins.placeholder "out" + "/lib"}"
+    "cross_compiling=true"
+    "--disable-multilib"
+  ];
+}
diff --git a/pkgs/development/compilers/gcc-ng/11/libssp/fix-include-dir.patch b/pkgs/development/compilers/gcc-ng/11/libssp/fix-include-dir.patch
new file mode 100644
index 000000000000..f183e76899df
--- /dev/null
+++ b/pkgs/development/compilers/gcc-ng/11/libssp/fix-include-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/libssp/Makefile.am b/libssp/Makefile.am
+index 6045c320cfa..2a31d2805e7 100644
+--- a/libssp/Makefile.am
++++ b/libssp/Makefile.am
+@@ -39,7 +39,7 @@ AM_CFLAGS += $(XCFLAGS)
+ toolexeclib_LTLIBRARIES = libssp.la libssp_nonshared.la
+ 
+ target_noncanonical = @target_noncanonical@
+-libsubincludedir = $(libdir)/gcc/$(target_noncanonical)/$(gcc_version)/include
++libsubincludedir = $(includedir)
+ nobase_libsubinclude_HEADERS = ssp/ssp.h ssp/string.h ssp/stdio.h ssp/unistd.h
+ 
+ libssp_la_SOURCES = \
