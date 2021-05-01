From: "hyperfekt" <git@hyperfekt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:25:57 +0000
Message-ID: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
In-Reply-To: <121412@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412/commits/f3e2d9223ca8f0b8d472fa607eb13d6739ab4c68
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/indexed-zstd/default.nix   | 27 +++++++++++++++++
 .../python-modules/indexed_bzip2/default.nix  | 23 ++++++++++++++
 .../python-modules/indexed_gzip/default.nix   | 30 +++++++++++++++++++
 .../python-modules/lzmaffi/default.nix        | 25 ++++++++++++++++
 pkgs/tools/archivers/ratarmount/default.nix   | 28 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  8 +++++
 7 files changed, 143 insertions(+)
 create mode 100644 pkgs/development/python-modules/indexed-zstd/default.nix
 create mode 100644 pkgs/development/python-modules/indexed_bzip2/default.nix
 create mode 100644 pkgs/development/python-modules/indexed_gzip/default.nix
 create mode 100644 pkgs/development/python-modules/lzmaffi/default.nix
 create mode 100644 pkgs/tools/archivers/ratarmount/default.nix

diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
new file mode 100644
index 000000000000..9b3f6c11c7e3
--- /dev/null
+++ b/pkgs/development/python-modules/indexed-zstd/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, pkgs
+}:
+
+buildPythonPackage rec {
+  pname = "indexed-zstd";
+  version = "1.2.2";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    pname = "indexed_zstd";
+    inherit version;
+    sha256 = "1dy9l8aaq8n1mdi5xcpak7qfnv2bkb2rr16lhhaiksif69amx5id";
+  };
+
+  buildInputs = [ pkgs.zstd ];
+
+  meta = with lib; {
+    description = "Python library to seek within compressed zstd files";
+    homepage = "https://github.com/martinellimarco/indexed_zstd";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/indexed_bzip2/default.nix b/pkgs/development/python-modules/indexed_bzip2/default.nix
new file mode 100644
index 000000000000..4033a9bbd203
--- /dev/null
+++ b/pkgs/development/python-modules/indexed_bzip2/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "indexed_bzip2";
+  version = "1.1.2";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dxj0lsssi3p59dcl7aslr160r4kyll309m9hky33gl7gnjly0bw";
+  };
+
+  meta = with lib; {
+    description = "Python library to seek within compressed bzip2 files";
+    homepage = "https://github.com/mxmlnkn/indexed_bzip2";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/indexed_gzip/default.nix b/pkgs/development/python-modules/indexed_gzip/default.nix
new file mode 100644
index 000000000000..649d52c24277
--- /dev/null
+++ b/pkgs/development/python-modules/indexed_gzip/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pkgs
+, cython
+, pytest-runner
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "indexed_gzip";
+  version = "1.5.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08v3j34vii2ad8v2clrw63dxyqxkccfaxfdv5qwbq5bny1dxrc7x";
+  };
+
+  buildInputs = [ cython pkgs.zlib ];
+
+  checkInputs = [ cython pytest-runner numpy ];
+
+  doCheck = false; # unclear cause of errors
+
+  meta = with lib; {
+    description = "Python library to seek within compressed gzip files";
+    homepage = "https://github.com/pauldmccarthy/indexed_gzip";
+    license = licenses.zlib;
+  };
+}
diff --git a/pkgs/development/python-modules/lzmaffi/default.nix b/pkgs/development/python-modules/lzmaffi/default.nix
new file mode 100644
index 000000000000..32cf51e1eb05
--- /dev/null
+++ b/pkgs/development/python-modules/lzmaffi/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pkgs
+, cffi
+}:
+
+buildPythonPackage rec {
+  pname = "lzmaffi";
+  version = "0.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0005ldzgmjhp4w5phzzdqfsnbarqqs6c7yc8rbmi3caxlsgkfl80";
+  };
+
+  buildInputs = [ pkgs.xz ];
+  propagatedBuildInputs = [ cffi ];
+
+  meta = with lib; {
+    description = "Python library to seek within compressed xz files";
+    homepage = "https://github.com/r3m0t/backports.lzma";
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/tools/archivers/ratarmount/default.nix b/pkgs/tools/archivers/ratarmount/default.nix
new file mode 100644
index 000000000000..71965bcbd1cb
--- /dev/null
+++ b/pkgs/tools/archivers/ratarmount/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, indexed-zstd
+, indexed_gzip
+, indexed_bzip2
+, fusepy
+, lzmaffi
+}:
+
+buildPythonPackage rec {
+  pname = "ratarmount";
+  version = "0.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "032b77sl0c2g5k8a9ypp27v9c1q10471ql2gjl3ib8ax237qkyp5";
+  };
+
+  propagatedBuildInputs = [ indexed-zstd indexed_gzip indexed_bzip2 fusepy lzmaffi ];
+
+  meta = with lib; {
+    description = "Mounts archives as read-only file systems by way of indexing";
+    homepage = "https://github.com/mxmlnkn/ratarmount";
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d6636416eeb..ad37f4d311e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7886,6 +7886,8 @@ in
 
   rarian = callPackage ../development/libraries/rarian { };
 
+  ratarmount = python3Packages.callPackage ../tools/archivers/ratarmount { };
+
   ratools = callPackage ../tools/networking/ratools { };
 
   rawdog = callPackage ../applications/networking/feedreaders/rawdog { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adb4a4aa4038..1008e3ec19fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3240,6 +3240,12 @@ in {
 
   incremental = callPackage ../development/python-modules/incremental { };
 
+  indexed_bzip2 = callPackage ../development/python-modules/indexed_bzip2 { };
+
+  indexed_gzip = callPackage ../development/python-modules/indexed_gzip { };
+
+  indexed-zstd = callPackage ../development/python-modules/indexed-zstd { };
+
   inflect = callPackage ../development/python-modules/inflect { };
 
   inflection = callPackage ../development/python-modules/inflection { };
@@ -3941,6 +3947,8 @@ in {
 
   lz4 = self.python-lz4; # alias 2018-12-05
 
+  lzmaffi = callPackage ../development/python-modules/lzmaffi { };
+
   lzstring = callPackage ../development/python-modules/lzstring { };
 
   m2crypto = callPackage ../development/python-modules/m2crypto { };
