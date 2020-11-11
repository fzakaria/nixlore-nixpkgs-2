From: "mcncm" <33966432+mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.qutip: build with openmp
Date: Wed, 11 Nov 2020 07:39:25 +0000
Message-ID: <103412.patch.9e1b6539b6ea@nixpkgs.nixlore.dev>
In-Reply-To: <103412@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412/commits/9e1b6539b6ea4cc4a2b93900f25207eff07b9132
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Overridden `buildPhase` to build with openmp support
* As this does not appear to work with the Pypi version, which lacks
  certain .cpp source files, `fetchPypi` has been replaced with
  `fetchGitHub`.
* The correct tests have been added, but disabled, as they add a
  considerable amount of time after an already quite long build phase.
---
 .../python-modules/qutip/default.nix          | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 47aa57964799..14a13683272a 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -1,9 +1,8 @@
 { stdenv
-, lib
 , python
 , buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
 , setuptoolsBuildHook
 , gcc
 , hypothesis
@@ -19,10 +18,11 @@ buildPythonPackage rec {
   version = "4.5.2";
   disabled = pythonOlder "3.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    extension = "tar.gz";
-    sha256 = "18iz5wyixyj6v559my6rgi1w1gxg7b3wm5lfavkjz3ldjhd9m8sn";
+  src = fetchFromGitHub {
+    owner = "qutip";
+    repo = "qutip";
+    rev = "v${version}";
+    sha256 = "107jgkrhh6kwvcskx59jys5kf31jrwg1cdzd2b651hh3yhndh91r";
   };
 
   postPatch = ''
@@ -43,19 +43,23 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  buildPhase = ''
+  ${python.interpreter} setup.py --with-openmp bdist_wheel
+  '';
+
+  doCheck = false;
 
   checkInputs = [ hypothesis ];
 
   checkPhase = ''
     runHook preCheck
     pushd dist
-    ${python.interpreter} -c 'import numpy; numpy.test("fast", verbose=10)'
+    ${python.interpreter} -c 'import qutip.testing as qt; qt.run()'
     popd
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     description = "Quantum Toolbox in Python";
     homepage = "https://qutip.org";
     changelog = "http://qutip.org/docs/latest/changelog.html";
