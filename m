From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pynn: Init at 0.10.1
Date: Tue, 28 Feb 2023 18:39:20 +0000
Message-ID: <218851.patch.bf346e54797c@nixpkgs.nixlore.dev>
In-Reply-To: <218851@nixpkgs.nixlore.dev>
References: <218851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218851/commits/bf346e54797ce88b91254d74461ecdbb83b76aab
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynn/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynn/default.nix

diff --git a/pkgs/development/python-modules/pynn/default.nix b/pkgs/development/python-modules/pynn/default.nix
new file mode 100644
index 000000000000..cda3005992bc
--- /dev/null
+++ b/pkgs/development/python-modules/pynn/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, lazyarray
+, jinja2
+, docutils
+, mock
+, numpy
+, quantities
+, neo
+, setuptools
+, h5py
+, mpi4py
+}:
+
+buildPythonPackage rec {
+  pname = "pynn";
+
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    owner = "NeuralEnsemble";
+    repo = "PyNN";
+    rev = version;
+    sha256 = "vsR0TJTX3Z3boq+UHZPd7+vfUZ/kKbWGH7bKzcnMU3Q=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    lazyarray
+    jinja2
+    docutils
+    mock
+    numpy
+    quantities
+    neo
+    setuptools
+    h5py
+    mpi4py
+  ];
+  meta = with lib; {
+    description = "PyNN (pronounced 'pine') is a simulator-independent language for building neuronal network models.";
+    homepage = "https://github.com/NeuralEnsemble/PyNN";
+    license = with licenses; [ cecill20 ];
+    maintainers = with maintainers; [ davidcromp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e3d9c8a889e..60b94f2da65a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7287,6 +7287,8 @@ self: super: with self; {
 
   pyngrok = callPackage ../development/python-modules/pyngrok { };
 
+  pynn = callPackage ../development/python-modules/pynn { };
+
   pynndescent = callPackage ../development/python-modules/pynndescent { };
 
   pynobo = callPackage ../development/python-modules/pynobo { };
