From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] exdown: init at 0.7.0
Date: Sat, 10 Oct 2020 09:12:17 +0000
Message-ID: <100135.patch.21826b8842db@nixpkgs.nixlore.dev>
In-Reply-To: <100135@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135/commits/21826b8842db544daf94232acf5b4491b97b776e
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../exdown/add_empty_setup.patch              |  9 +++++++
 .../python-modules/exdown/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/exdown/add_empty_setup.patch
 create mode 100644 pkgs/development/python-modules/exdown/default.nix

diff --git a/pkgs/development/python-modules/exdown/add_empty_setup.patch b/pkgs/development/python-modules/exdown/add_empty_setup.patch
new file mode 100644
index 000000000000..967c3bcfeb16
--- /dev/null
+++ b/pkgs/development/python-modules/exdown/add_empty_setup.patch
@@ -0,0 +1,9 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..b908cbe
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,3 @@
++import setuptools
++
++setuptools.setup()
diff --git a/pkgs/development/python-modules/exdown/default.nix b/pkgs/development/python-modules/exdown/default.nix
new file mode 100644
index 000000000000..e8a9403c7560
--- /dev/null
+++ b/pkgs/development/python-modules/exdown/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, setuptools, importlib-metadata }:
+
+buildPythonPackage rec {
+  pname = "exdown";
+  version = "0.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hx2qx3bafg5cnk8ibb3plmx60i4z9ryclq6ijh3xm30n6ylhiyf";
+  };
+
+  propagatedBuildInputs = [ importlib-metadata ];
+
+  patches = [
+    ./add_empty_setup.patch
+  ];
+
+  meta = with lib; {
+    description = "A tool for extracting code blocks from Markdown files";
+    homepage = "https://github.com/nschloe/exdown";
+    license = licenses.mit;
+    maintainers = [ maintainers.wulfsta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9b7b8cd653e..52b6d263789d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1942,6 +1942,8 @@ in {
 
   exchangelib = callPackage ../development/python-modules/exchangelib { };
 
+  exdown = callPackage ../development/python-modules/exdown { };
+
   execnet = callPackage ../development/python-modules/execnet { };
 
   executing = callPackage ../development/python-modules/executing { };
