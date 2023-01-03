From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] opentsne: init at 0.6.2
Date: Tue, 03 Jan 2023 22:00:30 +0000
Message-ID: <208939.patch.734ed292201d@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/734ed292201db4f6793729bbca973a519848c172
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentsne/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentsne/default.nix

diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
new file mode 100644
index 000000000000..89747e9d3030
--- /dev/null
+++ b/pkgs/development/python-modules/opentsne/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, cython
+, numpy
+, scikit-learn
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "opentsne";
+  version = "0.6.2";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pavlin-policar";
+    repo = "openTSNE";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OFMk6q63tuSmhG/jeGakL1CYEKTj+829BMOa6pd/JEM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    cython
+    numpy
+    scikit-learn
+    scipy
+  ];
+
+  # No such file or directory: 'data/macosko_2015.pkl.gz'
+  doCheck = false;
+
+  pythonImportsCheck = [ "openTSNE" ];
+
+  meta = with lib; {
+    description = "A modular Python implementation of t-Distributed Stochasitc Neighbor Embedding (t-SNE)";
+    homepage = "https://opentsne.readthedocs.io";
+    changelog = "https://github.com/pavlin-policar/openTSNE/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 780bf69a350e..8c92526c62d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6568,6 +6568,8 @@ self: super: with self; {
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
+  opentsne = callPackage ../development/python-modules/opentsne { };
+
   openturns = toPythonModule (pkgs.openturns.override {
     python3Packages = self;
     enablePython = true;
