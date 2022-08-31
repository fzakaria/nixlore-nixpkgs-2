From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cura: 4.12.1 -> 5.1.0
Date: Wed, 31 Aug 2022 00:24:48 +0000
Message-ID: <189042.patch.4acb183ab519@nixpkgs.nixlore.dev>
In-Reply-To: <189042@nixpkgs.nixlore.dev>
References: <189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189042/commits/4acb183ab519bb5ed268e2cb3d4a6e0cc621666e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cura/default.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index 31202a4be6e3..c09f58b28280 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -3,32 +3,33 @@
 
 mkDerivation rec {
   pname = "cura";
-  version = "4.13.1";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "Cura";
     rev = version;
-    sha256 = "sha256-R88SdAxx3tkQCDInrFTKad1tPSDTSYaVAPUVmdk94Xk=";
+    sha256 = "sha256-Mt9fLJVD39QSjnUakfeCmwKfJZQSd2O9OzAiyGB2jpQ=";
   };
 
   materials = fetchFromGitHub {
     owner = "Ultimaker";
     repo = "fdm_materials";
-    rev = "4.13.2";
-    sha256 = "sha256-7y4OcbeQHv+loJ4cMgPU0e818Zsv90EwARdztNWS8zM=";
+    rev = version;
+    sha256 = "sha256-BZHPyKZePBGqd8loiknE0qUoLJCUy6cxBII598Eilg4";
   };
 
   buildInputs = [ qtbase qtquickcontrols2 qtgraphicaleffects ];
   propagatedBuildInputs = with python3.pkgs; [
     libsavitar numpy-stl pyserial requests uranium zeroconf pynest2d
-    sentry-sdk trimesh keyring
+    sentry-sdk trimesh keyring pyqt6
   ] ++ plugins;
   nativeBuildInputs = [ cmake python3.pkgs.wrapPython ];
 
   cmakeFlags = [
     "-DURANIUM_DIR=${python3.pkgs.uranium.src}"
     "-DCURA_VERSION=${version}"
+    "-DPython_SITELIB_LOCAL=python/site-packages"
   ];
 
   makeWrapperArgs = [
@@ -36,6 +37,10 @@ mkDerivation rec {
     "--set OMP_NUM_THREADS 1"
   ];
 
+  prePatch = ''
+  substituteInPlace CMakeLists.txt --replace cura/CuraVersion.py.in CuraVersion.py.jinja
+  '';
+
   postPatch = ''
     sed -i 's,/python''${PYTHON_VERSION_MAJOR}/dist-packages,/python''${PYTHON_VERSION_MAJOR}.''${PYTHON_VERSION_MINOR}/site-packages,g' CMakeLists.txt
     sed -i 's, executable_name = .*, executable_name = "${curaengine}/bin/CuraEngine",' plugins/CuraEngineBackend/CuraEngineBackend.py
@@ -51,8 +56,12 @@ mkDerivation rec {
   '';
 
   postFixup = ''
+    ls $out
+    ls $out/bin
+    ls $out/lib
     wrapPythonPrograms
-    wrapQtApp $out/bin/cura
+    wrapQtApp $out/bin/cura_app.py
+    ln -s $out/bin/cura_app.py $out/bin/cura
   '';
 
   meta = with lib; {
