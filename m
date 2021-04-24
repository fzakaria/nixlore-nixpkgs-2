From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fastnlo: rename to fastnlo_toolkit
Date: Sat, 24 Apr 2021 12:46:15 +0000
Message-ID: <120524.patch.91cee86221bb@nixpkgs.nixlore.dev>
In-Reply-To: <120524@nixpkgs.nixlore.dev>
References: <120524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120524/commits/91cee86221bb3086ba0f602a6393080264171910
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/physics/fastnlo/default.nix     | 66 -------------------
 .../physics/fastnlo_toolkit/default.nix       | 66 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 68 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/development/libraries/physics/fastnlo/default.nix
 create mode 100644 pkgs/development/libraries/physics/fastnlo_toolkit/default.nix

diff --git a/pkgs/development/libraries/physics/fastnlo/default.nix b/pkgs/development/libraries/physics/fastnlo/default.nix
deleted file mode 100644
index 87e2ae9631c5..000000000000
--- a/pkgs/development/libraries/physics/fastnlo/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, boost
-, fastjet
-, gfortran
-, lhapdf
-, python2
-, root
-, yoda
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fastnlo_toolkit";
-  version = "2.3.1pre-2402";
-
-  src = fetchurl {
-    url = "https://fastnlo.hepforge.org/code/v23/${pname}-${version}.tar.gz";
-    sha256 = "1h41xnqcz401x3zbs8i2dsb4xlhbv8i5ps0561p6y7gcyridgcbl";
-  };
-
-  buildInputs = [
-    boost
-    fastjet
-    gfortran
-    gfortran.cc.lib
-    lhapdf
-    python2
-    root
-    yoda
-  ];
-  propagatedBuildInputs = [
-    zlib
-  ];
-
-  preConfigure = ''
-    substituteInPlace ./fastnlotoolkit/Makefile.in \
-      --replace "-fext-numeric-literals" ""
-  '';
-
-  configureFlags = [
-    "--with-yoda=${yoda}"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "http://fastnlo.hepforge.org";
-    description = "Fast pQCD calculations for hadron-induced processes";
-    longDescription = ''
-      The fastNLO project provides computer code to create and evaluate fast
-      interpolation tables of pre-computed coefficients in perturbation theory
-      for observables in hadron-induced processes.
-
-      This allows fast theory predictions of these observables for arbitrary
-      parton distribution functions (of regular shape), renormalization or
-      factorization scale choices, and/or values of alpha_s(Mz) as e.g. needed
-      in PDF fits or in systematic studies. Very time consuming complete
-      recalculations are thus avoided.
-    '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ veprbl ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
new file mode 100644
index 000000000000..87e2ae9631c5
--- /dev/null
+++ b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchurl
+, boost
+, fastjet
+, gfortran
+, lhapdf
+, python2
+, root
+, yoda
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fastnlo_toolkit";
+  version = "2.3.1pre-2402";
+
+  src = fetchurl {
+    url = "https://fastnlo.hepforge.org/code/v23/${pname}-${version}.tar.gz";
+    sha256 = "1h41xnqcz401x3zbs8i2dsb4xlhbv8i5ps0561p6y7gcyridgcbl";
+  };
+
+  buildInputs = [
+    boost
+    fastjet
+    gfortran
+    gfortran.cc.lib
+    lhapdf
+    python2
+    root
+    yoda
+  ];
+  propagatedBuildInputs = [
+    zlib
+  ];
+
+  preConfigure = ''
+    substituteInPlace ./fastnlotoolkit/Makefile.in \
+      --replace "-fext-numeric-literals" ""
+  '';
+
+  configureFlags = [
+    "--with-yoda=${yoda}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "http://fastnlo.hepforge.org";
+    description = "Fast pQCD calculations for hadron-induced processes";
+    longDescription = ''
+      The fastNLO project provides computer code to create and evaluate fast
+      interpolation tables of pre-computed coefficients in perturbation theory
+      for observables in hadron-induced processes.
+
+      This allows fast theory predictions of these observables for arbitrary
+      parton distribution functions (of regular shape), renormalization or
+      factorization scale choices, and/or values of alpha_s(Mz) as e.g. needed
+      in PDF fits or in systematic studies. Very time consuming complete
+      recalculations are thus avoided.
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ veprbl ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 999c26e320bd..4e3ef5803440 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -193,6 +193,7 @@ mapAliases ({
   exfat-utils = exfat;                  # 2015-09-11
   facette = throw "facette has been removed."; # added 2020-01-06
   fast-neural-doodle = throw "fast-neural-doodle has been removed, as the upstream project has been abandoned"; # added 2020-03-28
+  fastnlo = fastnlo_toolkit; # added 2021-04-24
   fedora-coreos-config-transpiler = throw "fedora-coreos-config-transpiler has been renamed to 'butane'."; # added 2021-04-13
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H.";
   ffadoFull = ffado; # added 2018-05-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76c68e6b3952..e0aef466b093 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29550,7 +29550,7 @@ in
 
   fastjet-contrib = callPackage ../development/libraries/physics/fastjet-contrib { };
 
-  fastnlo = callPackage ../development/libraries/physics/fastnlo { };
+  fastnlo_toolkit = callPackage ../development/libraries/physics/fastnlo_toolkit { };
 
   geant4 = libsForQt5.callPackage ../development/libraries/physics/geant4 { };
 
