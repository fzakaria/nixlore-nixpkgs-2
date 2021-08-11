From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.pot: minor fixes from PR review
Date: Wed, 11 Aug 2021 19:25:33 +0000
Message-ID: <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
In-Reply-To: <133539@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539/commits/eb683a5d7753168523c9eb5b9166937f83327e62
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/POT/default.nix            | 54 ------------------
 .../python-modules/pot/default.nix            | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 56 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/POT/default.nix
 create mode 100644 pkgs/development/python-modules/pot/default.nix

diff --git a/pkgs/development/python-modules/POT/default.nix b/pkgs/development/python-modules/POT/default.nix
deleted file mode 100644
index a72303f6b4cc..000000000000
--- a/pkgs/development/python-modules/POT/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, fetchPypi
-, buildPythonPackage
-, numpy
-, scipy
-, cython
-, matplotlib
-, scikit-learn
-, cupy
-, pymanopt
-, autograd
-, pytestCheckHook
-, enableDimensionalityReduction ? false
-, enableGPU ? false
-}:
-
-buildPythonPackage rec {
-  pname = "pot";
-  version = "0.7.0";
-
-  src = fetchPypi {
-    pname = "POT";
-    inherit version;
-    sha256 = "01mdsiv8rlgqzvm3bds9aj49khnn33i523c2cqqrl10zg742pb6l";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "--cov-report= --cov=ot" \
-                ""
-  '';
-
-  nativeBuildInputs = [ numpy cython ];
-  propagatedBuildInputs = [ numpy scipy ]
-    ++ lib.optionals enableGPU [ cupy ]
-    ++ lib.optionals enableDimensionalityReduction [ pymanopt autograd ];
-  checkInputs = [ matplotlib scikit-learn pytestCheckHook ];
-
-  preCheck = ''
-    rm -r ot
-  '';
-
-  # GPU tests are always skipped because of sandboxing
-  disabledTests = [ "warnings" ];
-
-  pythonImportsCheck = [ "ot" "ot.lp" ];
-
-  meta = {
-    description = "Python Optimal Transport Library";
-    homepage = "https://pythonot.github.io/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yl3dy ];
-  };
-}
diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
new file mode 100644
index 000000000000..431c2e40487f
--- /dev/null
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+, scipy
+, cython
+, matplotlib
+, scikit-learn
+, cupy
+, pymanopt
+, autograd
+, pytestCheckHook
+, enableDimensionalityReduction ? false
+, enableGPU ? false
+}:
+
+buildPythonPackage rec {
+  pname = "pot";
+  version = "0.7.0";
+
+  src = fetchPypi {
+    pname = "POT";
+    inherit version;
+    sha256 = "01mdsiv8rlgqzvm3bds9aj49khnn33i523c2cqqrl10zg742pb6l";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "--cov-report= --cov=ot" ""
+  '';
+
+  nativeBuildInputs = [ numpy cython ];
+  propagatedBuildInputs = [ numpy scipy ]
+    ++ lib.optionals enableGPU [ cupy ]
+    ++ lib.optionals enableDimensionalityReduction [ pymanopt autograd ];
+  checkInputs = [ matplotlib scikit-learn pytestCheckHook ];
+
+  # To prevent importing of an incomplete package from the build directory
+  # instead of nix store (`ot` is the top-level package name).
+  preCheck = ''
+    rm -r ot
+  '';
+
+  # GPU tests are always skipped because of sandboxing
+  disabledTests = [ "warnings" ];
+
+  pythonImportsCheck = [ "ot" "ot.lp" ];
+
+  meta = {
+    description = "Python Optimal Transport Library";
+    homepage = "https://pythonot.github.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yl3dy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d138ed3039cc..62f8b77232e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5571,7 +5571,7 @@ in {
 
   postorius = callPackage ../servers/mail/mailman/postorius.nix { };
 
-  POT = callPackage ../development/python-modules/POT { };
+  pot = callPackage ../development/python-modules/pot { };
 
   potr = callPackage ../development/python-modules/potr { };
 
