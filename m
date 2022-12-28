From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] WIP: uranium builds at 5.2.0
Date: Wed, 28 Dec 2022 16:18:47 +0000
Message-ID: <208124.patch.248418f886d8@nixpkgs.nixlore.dev>
In-Reply-To: <208124@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124/commits/248418f886d8435246fa192d497db7bcf6298455
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uranium/default.nix        | 60 +++++++++++++++----
 1 file changed, 48 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index b0b6188f447b..e4ec9a2cdd48 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -1,8 +1,9 @@
 { lib, buildPythonPackage, fetchFromGitHub, python, cmake
+, fetchpatch
 , pyqt5, numpy, scipy, shapely, libarcus, cryptography, doxygen, gettext, pythonOlder }:
 
 buildPythonPackage rec {
-  version = "5.0.0";
+  version = "5.2.0";
   pname = "uranium";
   format = "other";
 
@@ -10,30 +11,65 @@ buildPythonPackage rec {
     owner = "Ultimaker";
     repo = "Uranium";
     rev = version;
-    sha256 = "0y98psfi5d982v941mh2jj3ln5wdsybmbz36wmh4lvgr67bdmdbf";
+    sha256 = "07npd2067zz968snw8gjazaibmqp5vjspd6k4nysglpsnfd9bfsj";
   };
 
+  patches = [
+    # Imported from Alpine:
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/testing/uranium/cmake-helpers.patch?id=7972f49701755aacaace54a72605176cba896999";
+      name = "uranium-cmake-helpers.patch";
+      sha256 = "0ivawvf4kyhwspz1jyvy7xb3s6lfhzg3dynnh82ax95nj6rzmi6p";
+    })
+    # Imported from Alpine:
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/testing/uranium/cmake.patch?id=7972f49701755aacaace54a72605176cba896999";
+      name = "uranium-cmake.patch";
+      sha256 = "145wgq32hh1gjcnnhnfcm8mzg3fgcv36zxmdjsg25sssbsc73vbk";
+    })
+  ];
+
   disabled = pythonOlder "3.5.0";
 
   buildInputs = [ python gettext ];
   propagatedBuildInputs = [ pyqt5 numpy scipy shapely libarcus cryptography ];
   nativeBuildInputs = [ cmake doxygen ];
 
-  postPatch = ''
-    sed -i \
-     -e "s,Resources.addSearchPath(os.path.join(os.path.abspath(os.path.dirname(__file__)).*,Resources.addSearchPath(\"$out/share/uranium/resources\")," \
-     -e "s,self._plugin_registry.addPluginLocation(os.path.join(os.path.abspath(os.path.dirname(__file__)).*,self._plugin_registry.addPluginLocation(\"$out/lib/uranium/plugins\")," \
-     UM/Application.py
-  '';
+  postPatch = lib.concatStrings [
+    # See comment on setting of `-DPython_SITELIB_LOCAL` below.
+    ''
+      sed -i \
+        -e "s,Python_SITELIB,Python_SITELIB_LOCAL," \
+        CMakeLists.txt
+    ''
+    # `uranium`'s relative search paths need to be fixed because these
+    # python files are installed in `$PREFIX/lib/python3.10/site-packages/UM/`
+    # but the dirs they seek are in `$PREFIX/share/` and `$PREFIX/lib/uranium/`.
+    ''
+      sed -i \
+       -e "s,Resources.addSearchPath(str(Path(__file__).parent.parent.joinpath("resources"))),Resources.addSearchPath(\"$out/share/uranium/resources\")," \
+       -e "s,self._plugin_registry.addPluginLocation(str(Path(__file__).parent.parent.joinpath("plugins"))),self._plugin_registry.addPluginLocation(\"$out/lib/uranium/plugins\")," \
+       UM/Application.py
+    ''
+  ];
 
   cmakeFlags = [
-    # The upstream code checks for an exact python version and errors out
-    # if we don't have that and do not pass `Python_VERSION` explicitly:
-    #     https://github.com/Ultimaker/Uranium/commit/21409e7b0af35bd61b13167b655345db5f481423#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR16
-    "-DPython_VERSION=${python.pythonVersion}"
     # Set install location to not be the global Python install dir
     # (which is read-only in the nix store); see:
+    # Note the `cmake.patch` above changes the variable that needs to be set
+    # from `Python_SITELIB_LOCAL` to `Python_SITELIB`,
+    # and our `postPatch` above undoes that, because otherwise we get error:
+    #     CMake Error at cmake_install.cmake:53 (file):
+    #       file INSTALL cannot make directory
+    #       "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/site-packages/UM":
+    #       Permission denied.
     "-DPython_SITELIB_LOCAL=${placeholder "out"}/${python.sitePackages}"
+
+    # Fixes cmake warning `GETTEXT_MSGINIT_EXECUTABLE is undefined!`
+    "-DGETTEXT_MSGINIT_EXECUTABLE=msginit"
+
+    # Fixes cmake warning about its absence.
+    "-DCURA_BINARY_DATA_DIRECTORY=${placeholder "out"}/share/cuda"
   ];
 
   meta = with lib; {
