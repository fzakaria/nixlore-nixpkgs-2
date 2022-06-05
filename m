From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wfdb: Modernize derivation
Date: Sun, 05 Jun 2022 03:50:08 +0000
Message-ID: <176334.patch.a488c39e0d53@nixpkgs.nixlore.dev>
In-Reply-To: <176334@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334/commits/a488c39e0d5384dafcbf5ad2677b6916e6e5e48d
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wfdb/builder.sh  | 17 ---------
 pkgs/tools/misc/wfdb/default.nix | 64 +++++++++++++++++++++-----------
 2 files changed, 43 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/tools/misc/wfdb/builder.sh

diff --git a/pkgs/tools/misc/wfdb/builder.sh b/pkgs/tools/misc/wfdb/builder.sh
deleted file mode 100644
index 4fda65e51eff..000000000000
--- a/pkgs/tools/misc/wfdb/builder.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-set -e
-unset PATH
-for p in $buildInputs; do
-  export PATH=$p/bin${PATH:+:}$PATH
-done
-
-tar -xzf $src
-
-for d in *; do
-  if [ -d "$d" ]; then
-    cd "$d"
-    break
-  fi
-done
-
-./configure --prefix=$out
-make install
diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
index 08bfb7e1906a..4157a76d8ecc 100644
--- a/pkgs/tools/misc/wfdb/default.nix
+++ b/pkgs/tools/misc/wfdb/default.nix
@@ -1,24 +1,46 @@
-{ stdenv, fetchurl, gnutar, gzip, gnumake, coreutils, gawk, gnused, gnugrep, bash, clang, which}:
-stdenv.mkDerivation {
-  name = "wfdb";
-  builder = "${bash}/bin/bash";
-  args = [ ./builder.sh ];
-  gcc = clang;
-  binutils = clang.bintools.bintools_bin;
-  buildInputs = [ gnutar gzip gnumake coreutils gawk gnused gnugrep which clang clang.bintools.bintools_bin ];
-  src = fetchurl{
-        url = https://archive.physionet.org/physiotools/wfdb.tar.gz;
-        sha256 = "6a76da12746a51bfcd1a87461c9578b6eef741933c83d7a5e5b16f605b44afdc";
+{ stdenv, lib, fetchzip, which, expat, curl }:
+stdenv.mkDerivation rec {
+  pname = "wfdb";
+  version = "10.6.2";
+
+  src = fetchzip {
+    url = "https://physionet.org/static/published-projects/wfdb/wfdb-software-package-${version}.zip";
+    sha256 = "sha256-ZNG1hOABdx6KEao5/7gd3nnVj5udfcS/BQullCn03QA=";
   };
-  system = builtins.currentSystem;
-  meta = with stdenv.lib; {
-  description = "A library for reading and writing files in the formats used by PhysioBank databases";
-  longDescription = ''
-    This is a set of functions (subroutines) for reading and writing files in the formats used by PhysioBank databases (among others). The WFDB library is LGPLed, and can be used by programs written in ANSI/ISO C, K&R C, C++, or Fortran, running under any operating system for which an ANSI/ISO or K&R C compiler is available, including all versions of Unix, MS-DOS, MS-Windows, the Macintosh OS, and VMS.
+
+  nativeBuildInputs = [
+    which # Used by ./configure to find build-time dependencies
+  ];
+
+  buildInputs = [
+    # Optional dependencies
+    expat
+    curl
+  ];
+
+  # Avoid tests that need the network
+  WFDB_NO_NET_CHECK = 1;
+  # Library checks are run during build phase already. doCheck adds the application tests
+  doCheck = true;
+  # Checks need the library and application binaries installed
+  preCheck = ''
+    make install
   '';
-  homepage = https://archive.physionet.org/physiotools/wfdb.shtml;
-  license = licenses.lgpl2;
-  maintainers = [ maintainers.maksteel ];
-  platforms = platforms.all;
-};
+
+  meta = with lib; {
+    description = "Application and library for reading and writing file formats used by PhysioBank database";
+    longDescription = ''
+      This is a set of functions (subroutines) for reading and writing files in
+      the formats used by PhysioBank databases (among others). The WFDB library
+      is LGPLed, and can be used by programs written in ANSI/ISO C, K&R C, C++,
+      or Fortran, running under any operating system for which an ANSI/ISO or
+      K&R C compiler is available, including all versions of Unix, MS-DOS,
+      MS-Windows, the Macintosh OS, and VMS.
+    '';
+    homepage = "https://physionet.org/content/wfdb";
+    # Library as LGPL2 and application as GPLv2 or later
+    license = [ licenses.lgpl2 licenses.gpl2Plus ];
+    maintainers = [ maintainers.maksteel ];
+    platforms = platforms.all;
+  };
 }
