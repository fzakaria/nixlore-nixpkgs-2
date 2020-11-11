From: "mcncm" <33966432+mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.qutip: init at 4.5.2
Date: Wed, 11 Nov 2020 07:39:23 +0000
Message-ID: <103412.patch.30c226693856@nixpkgs.nixlore.dev>
In-Reply-To: <103412@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412/commits/30c226693856350fd38f53d2b3f374c30b774548
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Does not use OpenMP by default
* May be overly conservative in disabling python versions older than 3.5
* Note that build time is a bit long, in part due to tests. It might be
  preferable to disable these in the future.
---
 .../python-modules/qutip/default.nix          | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/qutip/default.nix

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
new file mode 100644
index 000000000000..47aa57964799
--- /dev/null
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -0,0 +1,65 @@
+{ stdenv
+, lib
+, python
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, setuptoolsBuildHook
+, gcc
+, hypothesis
+, numpy
+, scipy
+, matplotlib
+, cython
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "qutip";
+  version = "4.5.2";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    sha256 = "18iz5wyixyj6v559my6rgi1w1gxg7b3wm5lfavkjz3ldjhd9m8sn";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "cython>=0.21" "cython" \
+      --replace "numpy>=1.12" "numpy" \
+      --replace "scipy>=1.0" "scipy"
+  '';
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    matplotlib
+    cython
+  ];
+
+  nativeBuildInputs = [ numpy scipy cython pytest setuptoolsBuildHook ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  checkInputs = [ hypothesis ];
+
+  checkPhase = ''
+    runHook preCheck
+    pushd dist
+    ${python.interpreter} -c 'import numpy; numpy.test("fast", verbose=10)'
+    popd
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Quantum Toolbox in Python";
+    homepage = "https://qutip.org";
+    changelog = "http://qutip.org/docs/latest/changelog.html";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mcncm ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 044f30e76174..5be4344d53e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6116,6 +6116,8 @@ in {
 
   queuelib = callPackage ../development/python-modules/queuelib { };
 
+  qutip = callPackage ../development/python-modules/qutip { };
+
   r2pipe = callPackage ../development/python-modules/r2pipe { };
 
   rabbitpy = callPackage ../development/python-modules/rabbitpy { };
