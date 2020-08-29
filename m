From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.Mako: normalize
Date: Sat, 29 Aug 2020 07:25:39 +0000
Message-ID: <96586.patch.2a3d4bfe7ec4@nixpkgs.nixlore.dev>
In-Reply-To: <96586@nixpkgs.nixlore.dev>
References: <96586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96586/commits/2a3d4bfe7ec489f7074299e4d248a9ca693f0d39
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/clightning.nix  |  2 +-
 pkgs/applications/misc/mako/default.nix       |  2 +-
 .../networking/p2p/deluge/1/default.nix       |  2 +-
 .../networking/p2p/deluge/2/default.nix       |  2 +-
 pkgs/applications/radio/gnss-sdr/default.nix  |  2 +-
 pkgs/applications/radio/gnuradio/default.nix  |  6 +--
 pkgs/applications/radio/uhd/default.nix       |  4 +-
 .../libraries/libplacebo/default.nix          |  2 +-
 pkgs/development/libraries/mesa/default.nix   |  2 +-
 .../python-modules/Mako/default.nix           | 40 -------------------
 .../python-modules/Nikola/default.nix         |  4 +-
 .../python-modules/alembic/default.nix        |  4 +-
 .../python-modules/dogpile.cache/default.nix  |  4 +-
 .../python-modules/ihatemoney/default.nix     |  4 +-
 .../python-modules/libgpuarray/default.nix    |  4 +-
 .../python-modules/mako/default.nix           | 40 +++++++++++++++++++
 .../python-modules/pecan/default.nix          |  4 +-
 .../python-modules/pwntools/default.nix       |  4 +-
 .../python-modules/pycuda/default.nix         |  4 +-
 .../python-modules/pyjade/default.nix         |  6 +--
 .../python-modules/pyopencl/default.nix       |  4 +-
 .../python-modules/pyramid_mako/default.nix   |  6 +--
 .../python-modules/pytest-bdd/default.nix     |  4 +-
 .../python-modules/reikna/default.nix         |  4 +-
 pkgs/servers/mautrix-telegram/default.nix     |  2 +-
 pkgs/tools/filesystems/ceph/default.nix       |  2 +-
 pkgs/tools/graphics/piglit/default.nix        |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 29 files changed, 85 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/development/python-modules/Mako/default.nix
 create mode 100644 pkgs/development/python-modules/mako/default.nix

diff --git a/pkgs/applications/blockchains/clightning.nix b/pkgs/applications/blockchains/clightning.nix
index 2467d3099220..9cc2147fd4fd 100644
--- a/pkgs/applications/blockchains/clightning.nix
+++ b/pkgs/applications/blockchains/clightning.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoconf autogen automake libtool pkgconfig which unzip gettext ];
   buildInputs =
-    let py3 = python3.withPackages (p: [ p.Mako ]);
+    let py3 = python3.withPackages (p: [ p.mako ]);
     in [ sqlite gmp zlib py3 ];
 
   makeFlags = [ "prefix=$(out) VERSION=v${version}" ];
diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
index e1b14acb46f4..abd4f2530cc9 100644
--- a/pkgs/applications/misc/mako/default.nix
+++ b/pkgs/applications/misc/mako/default.nix
@@ -4,7 +4,7 @@
 , wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
-  pname = "mako";
+  pname = "Mako";
   version = "1.4.1";
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/networking/p2p/deluge/1/default.nix b/pkgs/applications/networking/p2p/deluge/1/default.nix
index cafba65c788b..0138e743abca 100644
--- a/pkgs/applications/networking/p2p/deluge/1/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/1/default.nix
@@ -18,7 +18,7 @@ pythonPackages.buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = with pythonPackages; [
-    pyGtkGlade twisted Mako chardet pyxdg pyopenssl service-identity
+    pyGtkGlade twisted mako chardet pyxdg pyopenssl service-identity
     libtorrentRasterbar.dev libtorrentRasterbar.python setuptools
   ];
 
diff --git a/pkgs/applications/networking/p2p/deluge/2/default.nix b/pkgs/applications/networking/p2p/deluge/2/default.nix
index 2e9f08ce98a8..5a5fd932f722 100644
--- a/pkgs/applications/networking/p2p/deluge/2/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/2/default.nix
@@ -11,7 +11,7 @@ pythonPackages.buildPythonPackage rec {
   };
 
   propagatedBuildInputs = with pythonPackages; [
-    twisted Mako chardet pyxdg pyopenssl service-identity
+    twisted mako chardet pyxdg pyopenssl service-identity
     libtorrentRasterbar.dev libtorrentRasterbar.python setuptools
     setproctitle pillow rencode six zope_interface
     dbus-python pygobject3 pycairo
diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
index cc89ffb4f870..6380235177d6 100644
--- a/pkgs/applications/radio/gnss-sdr/default.nix
+++ b/pkgs/applications/radio/gnss-sdr/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     gnuradio
     orc
     pkgconfig
-    pythonPackages.Mako
+    pythonPackages.mako
 
     # UHD support is optional, but gnuradio is built with it, so there's
     # nothing to be gained by leaving it out.
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index dec968cd32d7..f6af9b27f228 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -18,9 +18,9 @@
 , scipy
 , matplotlib
 # => grc - the gnu radio companion
-, Mako
+, mako
 , cheetah
-, pygtk # Note: GR is migrating to Mako. Cheetah should be removed for GR3.8
+, pygtk # Note: GR is migrating to mako. Cheetah should be removed for GR3.8
 # => gr-wavelet: collection of wavelet blocks
 , gsl
 # => gr-qtgui: the Qt-based GUI
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optionals stdenv.isDarwin [ CoreAudio ];
 
   propagatedBuildInputs = [
-    Mako
+    mako
     cheetah
     numpy
     scipy
diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index e7ddb5787fac..fe50804cefc5 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
     ++ [ (stdenv.lib.optionalString stdenv.isAarch32 "-DCMAKE_CXX_FLAGS=-Wno-psabi") ]
   ;
 
-  # Python + Mako are always required for the build itself but not necessary for runtime.
-  pythonEnv = python3.withPackages (ps: with ps; [ Mako ]
+  # Python + mako are always required for the build itself but not necessary for runtime.
+  pythonEnv = python3.withPackages (ps: with ps; [ mako ]
     ++ optionals (enableLibuhd_Python_api) [ numpy setuptools ]
     ++ optionals (enableUtils) [ requests six ]
   );
diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
index 0b36efa189bb..f81cd4b991bb 100644
--- a/pkgs/development/libraries/libplacebo/default.nix
+++ b/pkgs/development/libraries/libplacebo/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python3Packages.Mako
+    python3Packages.mako
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index aa180b94d747..d6899ae099e8 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     pkgconfig meson ninja
     intltool bison flex file
-    python3Packages.python python3Packages.Mako
+    python3Packages.python python3Packages.mako
   ] ++ lib.optionals (elem "wayland" eglPlatforms) [
     wayland # For wayland-scanner during the build
   ];
diff --git a/pkgs/development/python-modules/Mako/default.nix b/pkgs/development/python-modules/Mako/default.nix
deleted file mode 100644
index c129e411a473..000000000000
--- a/pkgs/development/python-modules/Mako/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPyPy
-, markupsafe
-, mock
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "Mako";
-  version = "1.1.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "8195c8c1400ceb53496064314c6736719c6f25e7479cd24c77be3d9361cddc27";
-  };
-
-  propagatedBuildInputs = [ markupsafe ];
-  checkInputs = [ pytestCheckHook markupsafe mock ];
-
-  disabledTests = lib.optionals isPyPy [
-    # https://github.com/sqlalchemy/mako/issues/315
-    "test_alternating_file_names"
-    # https://github.com/sqlalchemy/mako/issues/238
-    "test_file_success"
-    "test_stdin_success"
-    # fails on pypy2.7
-    "test_bytestring_passthru"
-  ];
-
-  meta = with lib; {
-    description = "Super-fast templating language";
-    homepage = "https://www.makotemplates.org/";
-    changelog = "https://docs.makotemplates.org/en/latest/changelog.html";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ domenkozar ];
-  };
-}
diff --git a/pkgs/development/python-modules/Nikola/default.nix b/pkgs/development/python-modules/Nikola/default.nix
index 06a85a22033d..34e60acd68c3 100644
--- a/pkgs/development/python-modules/Nikola/default.nix
+++ b/pkgs/development/python-modules/Nikola/default.nix
@@ -11,7 +11,7 @@
 , pillow
 , dateutil
 , docutils
-, Mako
+, mako
 , unidecode
 , lxml
 , Yapsy
@@ -46,7 +46,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     # requirements.txt
-    doit pygments pillow dateutil docutils Mako markdown unidecode
+    doit pygments pillow dateutil docutils mako markdown unidecode
     lxml Yapsy PyRSS2Gen Logbook blinker natsort requests piexif Babel
     # requirements-extras.txt
     phpserialize jinja2 toml notebook ruamel_yaml aiohttp watchdog
diff --git a/pkgs/development/python-modules/alembic/default.nix b/pkgs/development/python-modules/alembic/default.nix
index 18a56936d9db..f62daef8d0d1 100644
--- a/pkgs/development/python-modules/alembic/default.nix
+++ b/pkgs/development/python-modules/alembic/default.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPythonPackage, fetchPypi
 , pytest, pytestcov, mock, coverage, setuptools
-, Mako, sqlalchemy, python-editor, dateutil
+, mako, sqlalchemy, python-editor, dateutil
 }:
 
 buildPythonPackage rec {
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ pytest pytestcov mock coverage ];
-  propagatedBuildInputs = [ Mako sqlalchemy python-editor dateutil setuptools ];
+  propagatedBuildInputs = [ mako sqlalchemy python-editor dateutil setuptools ];
 
   # no traditional test suite
   doCheck = false;
diff --git a/pkgs/development/python-modules/dogpile.cache/default.nix b/pkgs/development/python-modules/dogpile.cache/default.nix
index 32cb213af4f3..0c37c44ac87b 100644
--- a/pkgs/development/python-modules/dogpile.cache/default.nix
+++ b/pkgs/development/python-modules/dogpile.cache/default.nix
@@ -5,7 +5,7 @@
 , pytest
 , pytestcov
 , mock
-, Mako
+, mako
 , decorator
 , stevedore
 }:
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     pytest
   '';
 
-  checkInputs = [ pytest pytestcov mock Mako ];
+  checkInputs = [ pytest pytestcov mock mako ];
 
   propagatedBuildInputs = [ decorator stevedore ];
 
diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index 3e36b4dd8e2d..2ed8be5f955b 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -19,7 +19,7 @@
 , idna
 , itsdangerous
 , jinja2
-, Mako
+, mako
 , markupsafe
 , python-dateutil
 , pytz
@@ -100,7 +100,7 @@ buildPythonPackage rec {
     idna
     itsdangerous
     jinja2
-    Mako
+    mako
     markupsafe
     python-dateutil
     pytz
diff --git a/pkgs/development/python-modules/libgpuarray/default.nix b/pkgs/development/python-modules/libgpuarray/default.nix
index 40a4f6f7429f..5b294a2576b0 100644
--- a/pkgs/development/python-modules/libgpuarray/default.nix
+++ b/pkgs/development/python-modules/libgpuarray/default.nix
@@ -7,7 +7,7 @@
 , numpy
 , six
 , nose
-, Mako
+, mako
 , cudaSupport ? false, cudatoolkit , nvidia_x11
 , openclSupport ? true, ocl-icd, clblas
 }:
@@ -60,7 +60,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     six
-    Mako
+    mako
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
new file mode 100644
index 000000000000..c129e411a473
--- /dev/null
+++ b/pkgs/development/python-modules/mako/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPyPy
+, markupsafe
+, mock
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "Mako";
+  version = "1.1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8195c8c1400ceb53496064314c6736719c6f25e7479cd24c77be3d9361cddc27";
+  };
+
+  propagatedBuildInputs = [ markupsafe ];
+  checkInputs = [ pytestCheckHook markupsafe mock ];
+
+  disabledTests = lib.optionals isPyPy [
+    # https://github.com/sqlalchemy/mako/issues/315
+    "test_alternating_file_names"
+    # https://github.com/sqlalchemy/mako/issues/238
+    "test_file_success"
+    "test_stdin_success"
+    # fails on pypy2.7
+    "test_bytestring_passthru"
+  ];
+
+  meta = with lib; {
+    description = "Super-fast templating language";
+    homepage = "https://www.makotemplates.org/";
+    changelog = "https://docs.makotemplates.org/en/latest/changelog.html";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
index 332f5153a981..afb34048d303 100644
--- a/pkgs/development/python-modules/pecan/default.nix
+++ b/pkgs/development/python-modules/pecan/default.nix
@@ -4,7 +4,7 @@
 , isPy27
 # Python deps
 , logutils
-, Mako
+, mako
 , singledispatch
 , six
 , webtest
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     logutils
-    Mako
+    mako
     singledispatch
     six
     webtest
diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index fa4e4cc94191..6e6299c734cd 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -3,7 +3,7 @@
 , debugger
 , fetchPypi
 , isPy3k
-, Mako
+, mako
 , makeWrapper
 , packaging
 , pysocks
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    Mako
+    mako
     packaging
     pysocks
     pygments
diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index 3876485dd966..70e9fcde07a2 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -1,7 +1,7 @@
 { buildPythonPackage
 , fetchPypi
 , fetchFromGitHub
-, Mako
+, mako
 , boost
 , numpy
 , pytools
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     cudatoolkit
     compyte
     python
-    Mako
+    mako
   ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/python-modules/pyjade/default.nix b/pkgs/development/python-modules/pyjade/default.nix
index ad6742f5deb3..47072cff7fd8 100644
--- a/pkgs/development/python-modules/pyjade/default.nix
+++ b/pkgs/development/python-modules/pyjade/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi, pyramid_mako, nose, django, jinja2
-, tornado, pyramid, Mako, six }:
+, tornado, pyramid, mako, six }:
 
 buildPythonPackage rec {
   pname = "pyjade";
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "1mycn5cc9cp4fb0i2vzgkkk6d0glnkbilggwb4i99i09vr0vg5cd";
   };
 
-  buildInputs = [ pyramid_mako nose django jinja2 tornado pyramid Mako ];
+  buildInputs = [ pyramid_mako nose django jinja2 tornado pyramid mako ];
   propagatedBuildInputs = [ six ];
   postPatch = ''
     sed -i 's/1.4.99/1.99/' setup.py
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   # No tests distributed. https://github.com/syrusakbary/pyjade/issues/262
   doCheck = false;
   meta = with stdenv.lib; {
-    description = "Jade syntax template adapter for Django, Jinja2, Mako and Tornado templates";
+    description = "Jade syntax template adapter for Django, Jinja2, mako and Tornado templates";
     homepage    = "https://github.com/syrusakbary/pyjade";
     license     = licenses.mit;
     maintainers = with maintainers; [ nand0p ];
diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index e5eddd81d99c..816ef544a52e 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchPypi
 , buildPythonPackage
-, Mako
+, mako
 , pytest
 , numpy
 , cffi
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   checkInputs = [ pytest ];
   buildInputs = [ opencl-headers ocl-icd pybind11 ];
 
-  propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six Mako ];
+  propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six mako ];
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pyramid_mako/default.nix b/pkgs/development/python-modules/pyramid_mako/default.nix
index 2bae93d1e306..616896aa4b33 100644
--- a/pkgs/development/python-modules/pyramid_mako/default.nix
+++ b/pkgs/development/python-modules/pyramid_mako/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , webtest
 , pyramid
-, Mako
+, mako
 }:
 
 buildPythonPackage rec {
@@ -16,11 +16,11 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ webtest ];
-  propagatedBuildInputs = [ pyramid Mako ];
+  propagatedBuildInputs = [ pyramid mako ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/Pylons/pyramid_mako";
-    description = "Mako template bindings for the Pyramid web framework";
+    description = "mako template bindings for the Pyramid web framework";
     license = licenses.bsd0;
   };
 
diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
index ccde881d3839..5adbe2fc315b 100644
--- a/pkgs/development/python-modules/pytest-bdd/default.nix
+++ b/pkgs/development/python-modules/pytest-bdd/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildPythonPackage, fetchFromGitHub
 , execnet
 , glob2
-, Mako
+, mako
 , mock
 , parse
 , parse-type
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     sha256 = "1yqzz44as4pxffmg4hk9lijvnvlc2chg1maq1fbj5i4k4jpagvjz";
   };
 
-  propagatedBuildInputs = [ glob2 Mako parse parse-type py pytest six ];
+  propagatedBuildInputs = [ glob2 mako parse parse-type py pytest six ];
 
   # Tests require extra dependencies
   checkInputs = [ execnet mock pytest ];
diff --git a/pkgs/development/python-modules/reikna/default.nix b/pkgs/development/python-modules/reikna/default.nix
index ebe3dc772d72..263dddf9d2b6 100644
--- a/pkgs/development/python-modules/reikna/default.nix
+++ b/pkgs/development/python-modules/reikna/default.nix
@@ -4,7 +4,7 @@
 , sphinx
 , pytestcov
 , pytest
-, Mako
+, mako
 , numpy
 , funcsigs
 , withCuda ? false, pycuda
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   checkInputs = [ sphinx pytestcov pytest ];
 
-  propagatedBuildInputs = [ Mako numpy funcsigs ]
+  propagatedBuildInputs = [ mako numpy funcsigs ]
     ++ stdenv.lib.optional withCuda pycuda
     ++ stdenv.lib.optional withOpenCL pyopencl;
 
diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index c39d4fc0d861..11864c539b89 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -26,7 +26,7 @@ in buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    Mako
+    mako
     aiohttp
     mautrix
     sqlalchemy
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index b221025f85b8..272f1866e679 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -102,7 +102,7 @@ let
     ps.setuptools
     ps.virtualenv
     # Libraries needed by the python tools
-    ps.Mako
+    ps.mako
     ceph-common
     ps.cherrypy
     ps.dateutil
diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
index e2c2b6e6e972..e6dcfccc7d7c 100644
--- a/pkgs/tools/graphics/piglit/default.nix
+++ b/pkgs/tools/graphics/piglit/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxkbcommon
     (python3.withPackages (ps: with ps; [
-      Mako
+      mako
       numpy
     ]))
     waffle
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68e2ec2ce199..972f5ec32cd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20954,7 +20954,7 @@ in
   gnss-sdr = callPackage ../applications/radio/gnss-sdr { boost=boost166; };
 
   gnuradio = callPackage ../applications/radio/gnuradio {
-    inherit (python2Packages) cheetah lxml Mako matplotlib numpy python pyopengl pyqt4 scipy wxPython pygtk;
+    inherit (python2Packages) cheetah lxml mako matplotlib numpy python pyopengl pyqt4 scipy wxPython pygtk;
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
     fftw = fftwFloat;
     qwt = qwt6_qt4;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aeaf4de986ec..38e371c64d66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3618,7 +3618,7 @@ in {
 
   mail-parser = callPackage ../development/python-modules/mail-parser { };
 
-  Mako = callPackage ../development/python-modules/Mako { };
+  mako = callPackage ../development/python-modules/mako { };
 
   managesieve = callPackage ../development/python-modules/managesieve { };
 
