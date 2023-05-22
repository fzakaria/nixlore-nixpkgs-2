From: "Andres Navarro" <git@andresnav.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbugs: init at 3.2.3
Date: Mon, 22 May 2023 21:25:57 +0000
Message-ID: <233502.patch.f964d6a37080@nixpkgs.nixlore.dev>
In-Reply-To: <233502@nixpkgs.nixlore.dev>
References: <233502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233502/commits/f964d6a37080ef86082f51e013499c4aed0185de
X-GitHub-Login: andres-nav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../machine-learning/openbugs/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/science/machine-learning/openbugs/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ab481094581e..aa2217bb5cc4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -911,6 +911,12 @@
     githubId = 293191;
     name = "Andres Loeh";
   };
+  andresnav = {
+    email = "nix@andresnav.com";
+    github = "andres-nav";
+    githubId = 118762770;
+    name = "Andres Navarro";
+  };
   andresilva = {
     email = "andre.beat@gmail.com";
     github = "andresilva";
diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
new file mode 100644
index 000000000000..b2f932aa58b2
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/openbugs/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchurl
+, glibc_multi
+, gcc_multi
+, libgccjit
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openbugs";
+  version = "3.2.3";
+
+  src = fetchurl {
+    url = "https://www.mrc-bsu.cam.ac.uk/wp-content/uploads/2018/04/OpenBUGS-${version}.tar.gz";
+    sha256 = "sha256-oonE2gxKw3H4ATImyF69Cp4d7F3puFiVDkhUy4FLTtg=";
+  };
+
+  nativeBuildInputs = [ glibc_multi gcc_multi libgccjit ];
+
+  configurePhase = ''
+    ./configure
+  '';
+
+  buildPhase = ''
+    cd src
+    make
+    cd ..
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cd src
+    cp OpenBUGSCli $out/bin/openbugs
+    cd ..
+
+    cp -r lib $out
+    cp -r doc $out
+  '';
+
+
+  meta = with lib; {
+    description = "Open source program for Bayesian modelling based on MCMC";
+    homepage = "https://www.mrc-bsu.cam.ac.uk/software/bugs/openbugs/";
+    maintainers = with maintainers; [ andresnav ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 801d7b1e3056..d3969da7537d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1600,6 +1600,8 @@ with pkgs;
 
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
+  openbugs = callPackage ../applications/science/machine-learning/openbugs { };
+
   paperview = callPackage ../tools/X11/paperview { };
 
   pferd = callPackage ../tools/misc/pferd { };
