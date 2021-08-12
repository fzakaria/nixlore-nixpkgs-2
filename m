From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] icestorm: move the directory to pkgs/development/embedded/fpga/
Date: Thu, 12 Aug 2021 19:02:22 +0000
Message-ID: <133653.patch.0aafe24e76fb@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/0aafe24e76fb8ca3e279d404dce550db6bf5ebdd
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/fpga/icestorm/default.nix        | 70 +++++++++++++++++++
 pkgs/development/tools/icestorm/default.nix   | 70 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 71 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/development/embedded/fpga/icestorm/default.nix
 delete mode 100644 pkgs/development/tools/icestorm/default.nix

diff --git a/pkgs/development/embedded/fpga/icestorm/default.nix b/pkgs/development/embedded/fpga/icestorm/default.nix
new file mode 100644
index 000000000000..2644821529b7
--- /dev/null
+++ b/pkgs/development/embedded/fpga/icestorm/default.nix
@@ -0,0 +1,70 @@
+{ lib, stdenv, fetchFromGitHub
+, pkg-config, libftdi1
+, python3, pypy3
+
+# PyPy yields large improvements in build time and runtime performance, and
+# IceStorm isn't intended to be used as a library other than by the nextpnr
+# build process (which is also sped up by using PyPy), so we use it by default.
+# See 18839e1 for more details.
+#
+# FIXME(aseipp, 3/1/2021): pypy seems a bit busted since stdenv upgrade to gcc
+# 10/binutils 2.34, so short-circuit this for now in passthru below (done so
+# that downstream overrides can't re-enable pypy and break their build somehow)
+, usePyPy ? stdenv.hostPlatform.system == "x86_64-linux"
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icestorm";
+  version = "2020.12.04";
+
+  passthru = rec {
+    pythonPkg = if (false && usePyPy) then pypy3 else python3;
+    pythonInterp = pythonPkg.interpreter;
+  };
+
+  src = fetchFromGitHub {
+    owner  = "YosysHQ";
+    repo   = "icestorm";
+    rev    = "7afc64b480212c9ac2ce7cb1622731a69a7d212c";
+    sha256 = "0vxhqs2fampglg3xlfwb35229iv96kvlwp1gyxrdrmlpznhkqdrk";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ passthru.pythonPkg libftdi1 ];
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  enableParallelBuilding = true;
+
+  # fix icebox_vlog chipdb path. icestorm issue:
+  #   https://github.com/cliffordwolf/icestorm/issues/125
+  #
+  # also, fix up the path to the chosen Python interpreter. for pypy-compatible
+  # platforms, it offers significant performance improvements.
+  patchPhase = ''
+    substituteInPlace ./icebox/icebox_vlog.py \
+      --replace /usr/local/share "$out/share"
+
+    for x in icefuzz/Makefile icebox/Makefile icetime/Makefile; do
+      substituteInPlace "$x" --replace python3 "${passthru.pythonInterp}"
+    done
+
+    for x in $(find . -type f -iname '*.py'); do
+      substituteInPlace "$x" \
+        --replace '/usr/bin/env python3' '${passthru.pythonInterp}'
+    done
+  '';
+
+  meta = {
+    description = "Documentation and tools for Lattice iCE40 FPGAs";
+    longDescription = ''
+      Project IceStorm aims at reverse engineering and
+      documenting the bitstream format of Lattice iCE40
+      FPGAs and providing simple tools for analyzing and
+      creating bitstream files.
+    '';
+    homepage    = "http://www.clifford.at/icestorm/";
+    license     = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ shell thoughtpolice emily ];
+    platforms   = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/icestorm/default.nix b/pkgs/development/tools/icestorm/default.nix
deleted file mode 100644
index 2644821529b7..000000000000
--- a/pkgs/development/tools/icestorm/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, pkg-config, libftdi1
-, python3, pypy3
-
-# PyPy yields large improvements in build time and runtime performance, and
-# IceStorm isn't intended to be used as a library other than by the nextpnr
-# build process (which is also sped up by using PyPy), so we use it by default.
-# See 18839e1 for more details.
-#
-# FIXME(aseipp, 3/1/2021): pypy seems a bit busted since stdenv upgrade to gcc
-# 10/binutils 2.34, so short-circuit this for now in passthru below (done so
-# that downstream overrides can't re-enable pypy and break their build somehow)
-, usePyPy ? stdenv.hostPlatform.system == "x86_64-linux"
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icestorm";
-  version = "2020.12.04";
-
-  passthru = rec {
-    pythonPkg = if (false && usePyPy) then pypy3 else python3;
-    pythonInterp = pythonPkg.interpreter;
-  };
-
-  src = fetchFromGitHub {
-    owner  = "YosysHQ";
-    repo   = "icestorm";
-    rev    = "7afc64b480212c9ac2ce7cb1622731a69a7d212c";
-    sha256 = "0vxhqs2fampglg3xlfwb35229iv96kvlwp1gyxrdrmlpznhkqdrk";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ passthru.pythonPkg libftdi1 ];
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  enableParallelBuilding = true;
-
-  # fix icebox_vlog chipdb path. icestorm issue:
-  #   https://github.com/cliffordwolf/icestorm/issues/125
-  #
-  # also, fix up the path to the chosen Python interpreter. for pypy-compatible
-  # platforms, it offers significant performance improvements.
-  patchPhase = ''
-    substituteInPlace ./icebox/icebox_vlog.py \
-      --replace /usr/local/share "$out/share"
-
-    for x in icefuzz/Makefile icebox/Makefile icetime/Makefile; do
-      substituteInPlace "$x" --replace python3 "${passthru.pythonInterp}"
-    done
-
-    for x in $(find . -type f -iname '*.py'); do
-      substituteInPlace "$x" \
-        --replace '/usr/bin/env python3' '${passthru.pythonInterp}'
-    done
-  '';
-
-  meta = {
-    description = "Documentation and tools for Lattice iCE40 FPGAs";
-    longDescription = ''
-      Project IceStorm aims at reverse engineering and
-      documenting the bitstream format of Lattice iCE40
-      FPGAs and providing simple tools for analyzing and
-      creating bitstream files.
-    '';
-    homepage    = "http://www.clifford.at/icestorm/";
-    license     = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ shell thoughtpolice emily ];
-    platforms   = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6af84fef3826..6d8cff653f40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13915,7 +13915,7 @@ with pkgs;
   iaca_3_0 = callPackage ../development/tools/iaca/3.0.nix { };
   iaca = iaca_3_0;
 
-  icestorm = callPackage ../development/tools/icestorm { };
+  icestorm = callPackage ../development/embedded/fpga/icestorm { };
 
   icmake = callPackage ../development/tools/build-managers/icmake { };
 
