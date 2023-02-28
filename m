From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazyarray: Init at 0.5.2
Date: Tue, 28 Feb 2023 18:39:19 +0000
Message-ID: <218851.patch.eb8181a8e670@nixpkgs.nixlore.dev>
In-Reply-To: <218851@nixpkgs.nixlore.dev>
References: <218851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218851/commits/eb8181a8e6700bd03652659ef694935ccd093c09
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazyarray/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/lazyarray/default.nix

diff --git a/pkgs/development/python-modules/lazyarray/default.nix b/pkgs/development/python-modules/lazyarray/default.nix
new file mode 100644
index 000000000000..10c4d2159430
--- /dev/null
+++ b/pkgs/development/python-modules/lazyarray/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "lazyarray";
+
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "NeuralEnsemble";
+    repo = "lazyarray";
+    rev = "9d60f2c";
+    sha256 = "D4KzICEdCoA1S8uKRU76Q6PfcolbuZsLAtDIm4a94wo=";
+  };
+
+  # Test based on py2
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+  meta = with lib; {
+    description = "lazyarray is a Python package that provides a lazily-evaluated numerical array class, larray, based on and compatible with NumPy arrays.";
+    homepage = "https://github.com/NeuralEnsemble/lazyarray";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ davidcromp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98343756db20..7e3d9c8a889e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5266,6 +5266,8 @@ self: super: with self; {
 
   lazy = callPackage ../development/python-modules/lazy { };
 
+  lazyarray = callPackage ../development/python-modules/lazyarray { };
+
   lazy_import = callPackage ../development/python-modules/lazy_import { };
 
   lazy-object-proxy = callPackage ../development/python-modules/lazy-object-proxy { };
