From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel-scripts: init at 0.10.1
Date: Tue, 14 Jun 2022 10:48:54 +0000
Message-ID: <177629.patch.b6d03a974779@nixpkgs.nixlore.dev>
In-Reply-To: <177629@nixpkgs.nixlore.dev>
References: <177629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177629/commits/b6d03a97477900bb57cdb43c878582dd92f10e58
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/crystfel/attributes.nix   |  10 +
 .../science/physics/crystfel/core.nix         | 226 ++++++++++++++++++
 .../science/physics/crystfel/default.nix      | 226 ------------------
 .../science/physics/crystfel/scripts.nix      | 134 +++++++++++
 .../physics/crystfel/stream_grep_Makefile_PL  |   6 +
 pkgs/top-level/all-packages.nix               |   6 +-
 6 files changed, 380 insertions(+), 228 deletions(-)
 create mode 100644 pkgs/applications/science/physics/crystfel/attributes.nix
 create mode 100644 pkgs/applications/science/physics/crystfel/core.nix
 delete mode 100644 pkgs/applications/science/physics/crystfel/default.nix
 create mode 100644 pkgs/applications/science/physics/crystfel/scripts.nix
 create mode 100644 pkgs/applications/science/physics/crystfel/stream_grep_Makefile_PL

diff --git a/pkgs/applications/science/physics/crystfel/attributes.nix b/pkgs/applications/science/physics/crystfel/attributes.nix
new file mode 100644
index 000000000000..4deeeb1c539c
--- /dev/null
+++ b/pkgs/applications/science/physics/crystfel/attributes.nix
@@ -0,0 +1,10 @@
+{ fetchurl }:
+rec {
+  crystfel-pname = "crystfel";
+  crystfel-version = "0.10.1";
+
+  crystfel-src = fetchurl {
+    url = "https://www.desy.de/~twhite/${crystfel-pname}/${crystfel-pname}-${crystfel-version}.tar.gz";
+    sha256 = "0i9d5ggalic7alj97dxjdys7010kxhm2cb4lwakvigl023j8ms79";
+  };
+}
diff --git a/pkgs/applications/science/physics/crystfel/core.nix b/pkgs/applications/science/physics/crystfel/core.nix
new file mode 100644
index 000000000000..22f20102b175
--- /dev/null
+++ b/pkgs/applications/science/physics/crystfel/core.nix
@@ -0,0 +1,226 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchFromGitHub
+, cmake
+, lz4
+, bzip2
+, gfortran
+, m4
+, hdf5
+, gsl
+, slurm
+, unzip
+, makeWrapper
+, meson
+, git
+, ninja
+, eigen
+, pkg-config
+, wrapGAppsHook
+, flex
+, bison
+, doxygen
+, opencl-headers
+, ncurses
+, msgpack
+, fftw
+, zeromq
+, ocl-icd
+, gtk3
+, gdk-pixbuf
+, argp-standalone
+, memorymappingHook
+, withGui ? true
+, withBitshuffle ? true
+}:
+
+let
+  attributes = import ./attributes.nix { inherit fetchurl; };
+
+  libccp4 = stdenv.mkDerivation rec {
+    pname = "libccp4";
+    version = "6.5.1";
+    src = fetchurl {
+      # Original mirror, now times out
+      # url = "ftp://ftp.ccp4.ac.uk/opensource/${pname}-${version}.tar.gz";
+      url = "https://deb.debian.org/debian/pool/main/libc/${pname}/${pname}_${version}.orig.tar.gz";
+      sha256 = "1rfvjliny29vy5bdi6rrjaw9hhhhh72pw536xwvqipqcjlylf2r8";
+    };
+    nativeBuildInputs = [ gfortran m4 ];
+    buildInputs = [ hdf5 gsl ];
+
+    configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
+
+    # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
+    # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
+    # preprocessor flag.
+    preBuild = ''
+      makeFlagsArray+=(CFLAGS='-DNIX_PROVIDED_SYMOP_FILE=\"$out/share/syminfo.lib\"')
+      export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
+    '';
+    makeFlags = [ "CFLAGS='-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/syminfo.lib\"" ];
+
+    patches = [
+      ./libccp4-use-hardcoded-syminfo-lib.patch
+      ./0002-fix-ftbfs-with-gcc-10.patch
+    ];
+  };
+  # This is the statically-linked, pre-built binary of mosflm. Compiling it ourselves turns out to be very difficult
+  # since the build process is very hard-coded for a specific machine, architecture, and libraries.
+  mosflm =
+    let
+      version = "7.4.0";
+      src =
+        if stdenv.isDarwin then
+          fetchurl
+            {
+              url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${builtins.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-osx-64-noX11.zip";
+              sha256 = "1da5wimv3kl8bccp49j69vh8gi28cn7axg59lrmb38s68c618h7j";
+            }
+        else
+          fetchurl {
+            url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${builtins.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-linux-64-noX11.zip";
+            sha256 = "1rqh3nprxfmnyihllw31nb8i3wfhybmsic6y7z6wn4rafyv3w4fk";
+          };
+      mosflmBinary = if stdenv.isDarwin then "bin/mosflm" else "mosflm-linux-64-noX11";
+    in
+    stdenv.mkDerivation rec {
+      pname = "mosflm";
+
+      inherit version src;
+
+      dontBuild = true;
+
+      nativeBuildInputs = [ unzip makeWrapper ];
+
+      sourceRoot = ".";
+
+      # mosflm statically links against its own libccp4, which as the syminfo.lib environment variable problem.
+      # Here, we circumvent it by creating a little wrapper script that calls mosflm after setting the SYMINFO variable.
+      installPhase = ''
+        mkdir -p $out/bin
+        cp ${mosflmBinary} $out/bin/mosflm-raw
+        makeWrapper $out/bin/mosflm-raw $out/bin/mosflm --set SYMINFO ${libccp4}/share/syminfo.lib --add-flags -n
+      '';
+    };
+
+  xgandalf = stdenv.mkDerivation rec {
+    pname = "xgandalf";
+    version = "c15afa2381d5f87d4aefcc8181a15b4a6fd3a955";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/thomas.white/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
+      sha256 = "11i1w57a3rpnb4x5y4n8d3iffn5m9w1zydl69syzljdk3aqg2pv8";
+    };
+
+    nativeBuildInputs = [ meson pkg-config ninja ];
+    buildInputs = [ eigen ];
+  };
+
+  pinkIndexer = stdenv.mkDerivation rec {
+    pname = "pinkindexer";
+    version = "8a828788f8272a89d484b00afbd2500c2c1ff974";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/thomas.white/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
+      sha256 = "1mkgf1xd91ay0z0632kzxm0z3wcxf0cayjvs6a3znds72dkhfsyh";
+    };
+
+    nativeBuildInputs = [ meson pkg-config ninja ];
+    buildInputs = [ eigen ];
+  };
+
+  fdip = stdenv.mkDerivation rec {
+    pname = "fdip";
+    version = "29da626f17f66d5c0780fc59b1eafb7c85b81dd6";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/philipp.middendorf/fdip/-/archive/${version}/fdip-${version}.tar.gz";
+      sha256 = "184l76r4fgznq54rnhgjk7dg41kqdl0d1da02vr5y4cs2fyqppky";
+    };
+
+    nativeBuildInputs = [ meson ninja pkg-config ];
+    buildInputs = [ eigen ];
+  };
+
+  hdf5-external-filter-plugins = stdenv.mkDerivation rec {
+    pname = "HDF5-External-Filter-Plugins";
+    version = "0.1.0";
+    src = fetchFromGitHub {
+      owner = "nexusformat";
+      repo = pname;
+      rev = "d469f175e5273c1d488e71a6134f84088f57d39c";
+      sha256 = "1jrzzh75i68ad1yrim7s1nx9wy0s49ghkziahs71mm5azprm6gh9";
+    };
+
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ hdf5 lz4 bzip2 ];
+
+    cmakeFlags = [
+      "-DENABLE_BITSHUFFLE_PLUGIN=yes"
+      "-DENABLE_LZ4_PLUGIN=yes"
+      "-DENABLE_BZIP2_PLUGIN=yes"
+    ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = attributes.crystfel-pname;
+  version = attributes.crystfel-version;
+  src = attributes.crystfel-src;
+  nativeBuildInputs = [ meson pkg-config ninja flex bison doxygen opencl-headers ]
+    ++ lib.optionals withGui [ wrapGAppsHook ];
+  buildInputs = [
+    hdf5
+    gsl
+    ncurses
+    msgpack
+    fftw
+    fdip
+    zeromq
+    ocl-icd
+    libccp4
+    mosflm
+    pinkIndexer
+    xgandalf
+    makeWrapper
+  ] ++ lib.optionals withGui [ gtk3 gdk-pixbuf ]
+  ++ lib.optionals stdenv.isDarwin [
+    argp-standalone
+    memorymappingHook
+  ]
+  # slurm is not available for Darwin; when it is, remove the condition
+  ++ lib.optionals (!stdenv.isDarwin) [ slurm ]
+  # hdf5-external-filter-plugins doesn't link on Darwin
+  ++ lib.optionals (withBitshuffle && !stdenv.isDarwin) [ hdf5-external-filter-plugins ];
+
+  patches = [ ./link-to-argp-standalone-if-needed.patch ];
+
+  # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
+  # we'd have to do that for every CrystFEL executable (indexamajig, crystfel, partialator). Better to just
+  # hard-code mosflm's path once.
+  postPatch = ''
+    sed -i -e 's#execlp("mosflm"#execl("${mosflm}/bin/mosflm"#' libcrystfel/src/indexers/mosflm.c;
+  '';
+
+  postInstall = lib.optionalString (withBitshuffle && !stdenv.isDarwin) ''
+    for file in $out/bin/*; do
+      wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
+    done
+  '';
+
+  meta = with lib; {
+    description = "Data processing for serial crystallography";
+    longDescription = ''
+      CrystFEL is a suite of programs for processing (and simulating) Bragg diffraction data from "serial crystallography" experiments, often (but not always) performed using an X-ray Free-Electron Laser. Compared to rotation data, some of the particular characteristics of such data which call for a specialised software suite are:
+
+      - The sliced, rather than integrated, measurement of intensity data. Many, if not all reflections are partially integrated.
+      - Many patterns (thousands) are required - high throughput is needed.
+      - The crystal orientations in each pattern are random and uncorrelated.
+      - Merging into lower symmetry point groups may require the resolution of indexing ambiguities.'';
+    homepage = "https://www.desy.de/~twhite/crystfel/";
+    changelog = "https://www.desy.de/~twhite/crystfel/changes.html";
+    downloadPage = "https://www.desy.de/~twhite/crystfel/download.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pmiddend ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+
+}
diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
deleted file mode 100644
index 85b18eb82fd7..000000000000
--- a/pkgs/applications/science/physics/crystfel/default.nix
+++ /dev/null
@@ -1,226 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchFromGitHub
-, cmake
-, lz4
-, bzip2
-, gfortran
-, m4
-, hdf5
-, gsl
-, slurm
-, unzip
-, makeWrapper
-, meson
-, git
-, ninja
-, eigen
-, pkg-config
-, wrapGAppsHook
-, flex
-, bison
-, doxygen
-, opencl-headers
-, ncurses
-, msgpack
-, fftw
-, zeromq
-, ocl-icd
-, gtk3
-, gdk-pixbuf
-, argp-standalone
-, memorymappingHook
-, withGui ? true
-, withBitshuffle ? true
-}:
-
-let
-  libccp4 = stdenv.mkDerivation rec {
-    pname = "libccp4";
-    version = "6.5.1";
-    src = fetchurl {
-      # Original mirror, now times out
-      # url = "ftp://ftp.ccp4.ac.uk/opensource/${pname}-${version}.tar.gz";
-      url = "https://deb.debian.org/debian/pool/main/libc/${pname}/${pname}_${version}.orig.tar.gz";
-      sha256 = "1rfvjliny29vy5bdi6rrjaw9hhhhh72pw536xwvqipqcjlylf2r8";
-    };
-    nativeBuildInputs = [ gfortran m4 ];
-    buildInputs = [ hdf5 gsl ];
-
-    configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
-
-    # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
-    # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
-    # preprocessor flag.
-    preBuild = ''
-      makeFlagsArray+=(CFLAGS='-DNIX_PROVIDED_SYMOP_FILE=\"$out/share/syminfo.lib\"')
-      export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
-    '';
-    makeFlags = [ "CFLAGS='-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/syminfo.lib\"" ];
-
-    patches = [
-      ./libccp4-use-hardcoded-syminfo-lib.patch
-      ./0002-fix-ftbfs-with-gcc-10.patch
-    ];
-  };
-  # This is the statically-linked, pre-built binary of mosflm. Compiling it ourselves turns out to be very difficult
-  # since the build process is very hard-coded for a specific machine, architecture, and libraries.
-  mosflm =
-    let
-      version = "7.4.0";
-      src =
-        if stdenv.isDarwin then
-          fetchurl
-            {
-              url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${builtins.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-osx-64-noX11.zip";
-              sha256 = "1da5wimv3kl8bccp49j69vh8gi28cn7axg59lrmb38s68c618h7j";
-            }
-        else
-          fetchurl {
-            url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${builtins.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-linux-64-noX11.zip";
-            sha256 = "1rqh3nprxfmnyihllw31nb8i3wfhybmsic6y7z6wn4rafyv3w4fk";
-          };
-      mosflmBinary = if stdenv.isDarwin then "bin/mosflm" else "mosflm-linux-64-noX11";
-    in
-    stdenv.mkDerivation rec {
-      pname = "mosflm";
-
-      inherit version src;
-
-      dontBuild = true;
-
-      nativeBuildInputs = [ unzip makeWrapper ];
-
-      sourceRoot = ".";
-
-      # mosflm statically links against its own libccp4, which as the syminfo.lib environment variable problem.
-      # Here, we circumvent it by creating a little wrapper script that calls mosflm after setting the SYMINFO variable.
-      installPhase = ''
-        mkdir -p $out/bin
-        cp ${mosflmBinary} $out/bin/mosflm-raw
-        makeWrapper $out/bin/mosflm-raw $out/bin/mosflm --set SYMINFO ${libccp4}/share/syminfo.lib --add-flags -n
-      '';
-    };
-
-  xgandalf = stdenv.mkDerivation rec {
-    pname = "xgandalf";
-    version = "c15afa2381d5f87d4aefcc8181a15b4a6fd3a955";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/thomas.white/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
-      sha256 = "11i1w57a3rpnb4x5y4n8d3iffn5m9w1zydl69syzljdk3aqg2pv8";
-    };
-
-    nativeBuildInputs = [ meson pkg-config ninja ];
-    buildInputs = [ eigen ];
-  };
-
-  pinkIndexer = stdenv.mkDerivation rec {
-    pname = "pinkindexer";
-    version = "8a828788f8272a89d484b00afbd2500c2c1ff974";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/thomas.white/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
-      sha256 = "1mkgf1xd91ay0z0632kzxm0z3wcxf0cayjvs6a3znds72dkhfsyh";
-    };
-
-    nativeBuildInputs = [ meson pkg-config ninja ];
-    buildInputs = [ eigen ];
-  };
-
-  fdip = stdenv.mkDerivation rec {
-    pname = "fdip";
-    version = "29da626f17f66d5c0780fc59b1eafb7c85b81dd6";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/philipp.middendorf/fdip/-/archive/${version}/fdip-${version}.tar.gz";
-      sha256 = "184l76r4fgznq54rnhgjk7dg41kqdl0d1da02vr5y4cs2fyqppky";
-    };
-
-    nativeBuildInputs = [ meson ninja pkg-config ];
-    buildInputs = [ eigen ];
-  };
-
-  hdf5-external-filter-plugins = stdenv.mkDerivation rec {
-    pname = "HDF5-External-Filter-Plugins";
-    version = "0.1.0";
-    src = fetchFromGitHub {
-      owner = "nexusformat";
-      repo = pname;
-      rev = "d469f175e5273c1d488e71a6134f84088f57d39c";
-      sha256 = "1jrzzh75i68ad1yrim7s1nx9wy0s49ghkziahs71mm5azprm6gh9";
-    };
-
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [ hdf5 lz4 bzip2 ];
-
-    cmakeFlags = [
-      "-DENABLE_BITSHUFFLE_PLUGIN=yes"
-      "-DENABLE_LZ4_PLUGIN=yes"
-      "-DENABLE_BZIP2_PLUGIN=yes"
-    ];
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "crystfel";
-  version = "0.10.1";
-  src = fetchurl {
-    url = "https://www.desy.de/~twhite/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0i9d5ggalic7alj97dxjdys7010kxhm2cb4lwakvigl023j8ms79";
-  };
-  nativeBuildInputs = [ meson pkg-config ninja flex bison doxygen opencl-headers ]
-    ++ lib.optionals withGui [ wrapGAppsHook ];
-  buildInputs = [
-    hdf5
-    gsl
-    ncurses
-    msgpack
-    fftw
-    fdip
-    zeromq
-    ocl-icd
-    libccp4
-    mosflm
-    pinkIndexer
-    xgandalf
-  ] ++ lib.optionals withGui [ gtk3 gdk-pixbuf ]
-  ++ lib.optionals stdenv.isDarwin [
-    argp-standalone
-    memorymappingHook
-  ]
-  # slurm is not available for Darwin; when it is, remove the condition
-  ++ lib.optionals (!stdenv.isDarwin) [ slurm ]
-  # hdf5-external-filter-plugins doesn't link on Darwin
-  ++ lib.optionals (withBitshuffle && !stdenv.isDarwin) [ hdf5-external-filter-plugins ];
-
-  patches = [ ./link-to-argp-standalone-if-needed.patch ];
-
-  # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
-  # we'd have to do that for every CrystFEL executable (indexamajig, crystfel, partialator). Better to just
-  # hard-code mosflm's path once.
-  postPatch = ''
-    sed -i -e 's#execlp("mosflm"#execl("${mosflm}/bin/mosflm"#' libcrystfel/src/indexers/mosflm.c;
-  '';
-
-  postInstall = lib.optionalString (withBitshuffle && !stdenv.isDarwin) ''
-    for file in $out/bin/*; do
-      wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
-    done
-  '';
-
-  meta = with lib; {
-    description = "Data processing for serial crystallography";
-    longDescription = ''
-      CrystFEL is a suite of programs for processing (and simulating) Bragg diffraction data from "serial crystallography" experiments, often (but not always) performed using an X-ray Free-Electron Laser. Compared to rotation data, some of the particular characteristics of such data which call for a specialised software suite are:
-
-      - The sliced, rather than integrated, measurement of intensity data. Many, if not all reflections are partially integrated.
-      - Many patterns (thousands) are required - high throughput is needed.
-      - The crystal orientations in each pattern are random and uncorrelated.
-      - Merging into lower symmetry point groups may require the resolution of indexing ambiguities.'';
-    homepage = "https://www.desy.de/~twhite/crystfel/";
-    changelog = "https://www.desy.de/~twhite/crystfel/changes.html";
-    downloadPage = "https://www.desy.de/~twhite/crystfel/download.html";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ pmiddend ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
-  };
-
-}
diff --git a/pkgs/applications/science/physics/crystfel/scripts.nix b/pkgs/applications/science/physics/crystfel/scripts.nix
new file mode 100644
index 000000000000..442fbe9c7574
--- /dev/null
+++ b/pkgs/applications/science/physics/crystfel/scripts.nix
@@ -0,0 +1,134 @@
+{ stdenv, python3Packages, fetchurl, perl, gnuplot, R, gnugrep, coreutils, crystfel-headless, perlPackages, symlinkJoin }:
+let attributes = import ./attributes.nix { inherit fetchurl; };
+in
+rec {
+  gnuplot-scripts = stdenv.mkDerivation {
+    name = "crystfel-gnuplot-scripts";
+    version = attributes.crystfel-version;
+    src = attributes.crystfel-src;
+    buildInputs = [ gnuplot ];
+    postPatch = ''
+      sed -ie 's#gnuplot#${gnuplot}/bin/gnuplot#' scripts/fg-graph
+      sed -i -e 's#gnuplot#${gnuplot}/bin/gnuplot#' -e 's#grep#${gnugrep}/bin/grep#' -e 's#paste#${coreutils}/bin/paste#'  scripts/plot-radius-resolution
+    '';
+    installPhase = ''
+      mkdir -p $out/bin
+      cp scripts/*gp $out/
+      cp scripts/fg-graph $out/bin
+      cp scripts/plot-radius-resolution $out/bin
+    '';
+  };
+  r-scripts = stdenv.mkDerivation {
+    name = "crystfel-r-scripts";
+    version = attributes.crystfel-version;
+    src = attributes.crystfel-src;
+    buildInputs = [ R ];
+    installPhase = ''
+      mkdir -p $out/bin
+      cp scripts/*.R $out/
+    '';
+  };
+  perl-scripts = stdenv.mkDerivation {
+    name = "crystfel-perl-scripts";
+    version = attributes.crystfel-version;
+    src = attributes.crystfel-src;
+    buildInputs = [ perl ];
+    installPhase = ''
+      mkdir -p $out/bin
+      cp scripts/alternate-stream $out/bin
+      cp scripts/cif2hkl $out/bin
+      cp scripts/eV-to-A $out/bin
+      cp scripts/split-indexed $out/bin
+      cp scripts/find-filename $out/bin
+      cp scripts/hkl2hkl $out/bin
+      cp scripts/indexed-filenames $out/bin
+    '';
+  };
+  stream_grep = perlPackages.buildPerlPackage {
+    pname = "crystfel-stream-grep";
+    version = attributes.crystfel-version;
+    src = attributes.crystfel-src;
+    propagatedBuildInputs = with perlPackages; [ GetoptLongDescriptive Switch ];
+    outputs = [ "out" "dev" ]; # no "devdoc"
+    preConfigure = ''
+      cp ${./stream_grep_Makefile_PL} Makefile.PL;
+    '';
+  };
+  python-scripts = python3Packages.buildPythonApplication rec {
+    name = "crystfel-python-scripts";
+    version = attributes.crystfel-version;
+    src = attributes.crystfel-src;
+
+    postUnpack =
+      let setupPy = builtins.toFile "setup.py" ''
+        from distutils.core import setup
+
+        setup(
+          name="crystfel-scripts",
+          version="1.0",
+          scripts=[
+            "scripts/detector-shift",
+            "scripts/ave-peak-resolution",
+            "scripts/ave-resolution",
+            "scripts/clean-stream.py",
+            "scripts/crystal-frame-number",
+            "scripts/display-hdf5",
+            "scripts/find-multiples",
+            "scripts/find-pairs",
+            "scripts/gaincal-to-saturation-map",
+            "scripts/eiger-badmap",
+            "scripts/euxfel-train-analysis",
+            "scripts/sum-hdf5-files",
+            "scripts/sum-peaks",
+            "scripts/transfer-geom",
+            "scripts/truncate-stream",
+            "scripts/turbo-index-lsf",
+            "scripts/Rsplit_surface.py",
+            "scripts/add-beam-params",
+            "scripts/plot-pr",
+            "scripts/plot-pr-contourmap",
+            "scripts/make-csplit",
+            "scripts/move-entire-detector",
+            "scripts/split-by-mask",
+            "scripts/stream2sol.py",
+            "scripts/peak-intensity",
+            "scripts/peakogram-stream",
+            "scripts/extract-geom"
+          ]
+        )
+      '';
+      in "cp ${setupPy} crystfel-${attributes.crystfel-version}/setup.py";
+
+    propagatedBuildInputs = [ python3Packages.numpy python3Packages.matplotlib python3Packages.h5py ];
+  };
+  combination-scripts = stdenv.mkDerivation {
+    name = "crystfel-combination-scripts";
+    version = attributes.crystfel-version;
+    src = attributes.crystfel-src;
+
+    postPatch = ''
+      sed -i\
+        -e 's#python clean-stream.py#${python-scripts}/bin/clean-stream.py#'\
+        -e 's#./alternate-stream#${perl-scripts}/bin/alternate-stream#'\
+        -e 's#process_hkl#${crystfel-headless}/bin/process_hkl#'\
+        -e 's#compare_hkl#${crystfel-headless}/bin/compare_hkl#'\
+        -e 's#python Rsplit_surface.py#${python-scripts}/bin/Rsplit_surface.py#'\
+        scripts/Rsplit_surface
+      sed -i\
+        -e 's#render_hkl#${crystfel-headless}/bin/render_hkl#'\
+        scripts/zone-axes
+    '';
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp scripts/Rsplit_surface $out/bin/
+      cp scripts/zone-axes $out/bin/
+    '';
+
+  };
+  all-scripts = symlinkJoin {
+    name = "crystfel-scripts";
+
+    paths = [ python-scripts perl-scripts combination-scripts stream_grep r-scripts gnuplot-scripts ];
+  };
+}
diff --git a/pkgs/applications/science/physics/crystfel/stream_grep_Makefile_PL b/pkgs/applications/science/physics/crystfel/stream_grep_Makefile_PL
new file mode 100644
index 000000000000..5b5b7e785924
--- /dev/null
+++ b/pkgs/applications/science/physics/crystfel/stream_grep_Makefile_PL
@@ -0,0 +1,6 @@
+use ExtUtils::MakeMaker;
+
+WriteMakefile(
+    NAME              => "CrystFEL::StreamGrep",
+    EXE_FILES      => ["scripts/stream_grep"],
+);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60e4de34f5d8..97311aeb9da3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1920,9 +1920,11 @@ with pkgs;
 
   checkip = callPackage ../tools/networking/checkip { };
 
-  crystfel = callPackage ../applications/science/physics/crystfel { };
+  crystfel = callPackage ../applications/science/physics/crystfel/core.nix { };
 
-  crystfel-headless = callPackage ../applications/science/physics/crystfel { withGui = false; };
+  crystfel-headless = callPackage ../applications/science/physics/crystfel/core.nix { withGui = false; };
+
+  crystfel-scripts = (callPackage ../applications/science/physics/crystfel/scripts.nix { }).all-scripts;
 
   ec2-api-tools = callPackage ../tools/virtualization/ec2-api-tools { };
 
