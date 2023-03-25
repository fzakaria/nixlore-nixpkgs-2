From: "stevan" <stevan@dedovic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] vpype: init at 1.13.0
Date: Sat, 25 Mar 2023 09:48:28 +0000
Message-ID: <223031.patch.d11d60a45334@nixpkgs.nixlore.dev>
In-Reply-To: <223031@nixpkgs.nixlore.dev>
References: <223031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223031/commits/d11d60a453341a2c4ec39c100c9c7086e372632f
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vpype/default.nix          | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/vpype/default.nix

diff --git a/pkgs/development/python-modules/vpype/default.nix b/pkgs/development/python-modules/vpype/default.nix
new file mode 100644
index 000000000000..a69b20e8ce88
--- /dev/null
+++ b/pkgs/development/python-modules/vpype/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, asteval
+, buildPythonPackage
+, cachetools
+, click
+, fetchFromGitHub
+, multiprocess
+, numpy
+, pnoise
+, poetry-core
+, pytest-benchmark
+, pytest-mpl
+, pytest-xdist
+, pytestCheckHook
+, scipy
+, shapely
+, svgelements
+, svgwrite
+, tomli
+}:
+
+buildPythonPackage rec {
+  version = "1.13.0";
+  pname = "vpype";
+
+  src = fetchFromGitHub {
+    owner = "abey79";
+    repo = "vpype";
+    rev = version;
+    sha256 = "sha256-HiN/Jqn24KywxNIeOxm/TAA9cIOm3QXKYkB8HysRnfI=";
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = [
+    asteval
+    cachetools
+    click
+    multiprocess
+    numpy
+    pnoise
+    pytest-benchmark
+    pytest-mpl
+    pytest-xdist
+    pytestCheckHook
+    scipy
+    shapely
+    svgelements
+    svgwrite
+    tomli
+  ];
+
+  pythonImportsCheck = [ "vpype" ];
+  disabledTestPaths = [
+    # ignoring graphical tests
+    "tests/test_show.py"
+    "tests/test_viewer.py"
+    "tests/test_benchmarks.py"
+    "tests/test_text.py"
+  ];
+
+  meta = with lib; {
+    description = "The Swiss Army knife of vector graphics for pen plotters";
+    homepage = "https://github.com/abey79/vpype";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdedovic ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6688208617ef..096893016d1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14479,6 +14479,8 @@ with pkgs;
     SDL = SDL_sixel;
   };
 
+  vpype = python3Packages.toPythonApplication python3Packages.vpype;
+
   vtm = callPackage ../tools/misc/vtm {
     stdenv = if stdenv.isDarwin then llvmPackages_16.stdenv else stdenv;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea022c070944..95fd80aa8519 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15337,6 +15337,8 @@ self: super: with self; {
 
   vpk = callPackage ../development/python-modules/vpk { };
 
+  vpype = callPackage ../development/python-modules/vpype { };
+
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
   vsts = callPackage ../development/python-modules/vsts { };
