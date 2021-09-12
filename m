From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scikit-misc: init at 0.1.4
Date: Sun, 12 Sep 2021 02:28:11 +0000
Message-ID: <137464.patch.807a7f558cf7@nixpkgs.nixlore.dev>
In-Reply-To: <137464@nixpkgs.nixlore.dev>
References: <137464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137464/commits/807a7f558cf74f25408d04a8f85c2db32bb9d3f7
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-misc/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-misc/default.nix

diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
new file mode 100644
index 000000000000..50dc2e561a0b
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-misc/default.nix
@@ -0,0 +1,42 @@
+{ buildPythonPackage
+, cython
+, fetchFromGitHub
+, gfortran
+, lib
+, numpy
+, pytestCheckHook
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "scikit-misc";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "has2k1";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1h8lxyazvq3b2c8blj131zn8wkbzjb8ynpr2a7yaanblfsbzdv92";
+  };
+
+  patchPhase = ''
+    substituteInPlace pytest.ini --replace "--cov --cov-report=xml" ""
+  '';
+
+  nativeBuildInputs = [ cython gfortran numpy ];
+
+  # Testing packages that involve cython is a little tricky. We need to point
+  # pytest to the output directory instead of the source directory. See
+  #   * https://github.com/NixOS/nixpkgs/pull/137038
+  #   * https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207
+  # for more information.
+  checkInputs = [ pytestCheckHook ];
+  pytestFlagsArray = [ "${builtins.placeholder "out"}/${python.sitePackages}" ];
+
+  meta = with lib; {
+    description = "Miscellaneous tools for scientific computing.";
+    homepage = "https://github.com/has2k1/scikit-misc";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ samuela ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83f610de4bf7..1e1e1ebabbb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8102,6 +8102,8 @@ in {
 
   scikit-learn-extra = callPackage ../development/python-modules/scikit-learn-extra { };
 
+  scikit-misc = callPackage ../development/python-modules/scikit-misc { };
+
   scikit-optimize = callPackage ../development/python-modules/scikit-optimize { };
 
   scikits-odes = callPackage ../development/python-modules/scikits-odes { };
