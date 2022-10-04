From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comicTagger: init at 1.5.0
Date: Tue, 04 Oct 2022 22:21:06 +0000
Message-ID: <194502.patch.a0aa61092b8b@nixpkgs.nixlore.dev>
In-Reply-To: <194502@nixpkgs.nixlore.dev>
References: <194502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194502/commits/a0aa61092b8b513beeda316e9d6bf100b06bf585
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests can still be added for the individual dependencies

closes #183011
---
 .../misc/comic-tagger/default.nix             | 58 +++++++++++++++++++
 .../python-modules/inflate64/default.nix      | 29 ++++++++++
 .../multivolumefile/default.nix               | 29 ++++++++++
 .../python-modules/py7zr/default.nix          | 49 ++++++++++++++++
 .../python-modules/pybcj/default.nix          | 29 ++++++++++
 .../development/python-modules/pyppmd/018.nix | 29 ++++++++++
 .../python-modules/pyppmd/default.nix         | 29 ++++++++++
 .../python-modules/pyzstd/default.nix         | 22 +++++++
 .../python-modules/thefuzz/default.nix        | 27 +++++++++
 .../python-modules/unrar-cffi/default.nix     | 30 ++++++++++
 .../python-modules/wordninja/default.nix      | 24 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            | 20 +++++++
 13 files changed, 377 insertions(+)
 create mode 100644 pkgs/applications/misc/comic-tagger/default.nix
 create mode 100644 pkgs/development/python-modules/inflate64/default.nix
 create mode 100644 pkgs/development/python-modules/multivolumefile/default.nix
 create mode 100644 pkgs/development/python-modules/py7zr/default.nix
 create mode 100644 pkgs/development/python-modules/pybcj/default.nix
 create mode 100644 pkgs/development/python-modules/pyppmd/018.nix
 create mode 100644 pkgs/development/python-modules/pyppmd/default.nix
 create mode 100644 pkgs/development/python-modules/pyzstd/default.nix
 create mode 100644 pkgs/development/python-modules/thefuzz/default.nix
 create mode 100644 pkgs/development/python-modules/unrar-cffi/default.nix
 create mode 100644 pkgs/development/python-modules/wordninja/default.nix

diff --git a/pkgs/applications/misc/comic-tagger/default.nix b/pkgs/applications/misc/comic-tagger/default.nix
new file mode 100644
index 000000000000..f86ac0d65231
--- /dev/null
+++ b/pkgs/applications/misc/comic-tagger/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pathvalidate
+, text2digits
+, pycountry
+, beautifulsoup4
+, importlib-metadata
+, natsort
+, pillow
+, py7zr
+, requests
+, thefuzz
+, typing-extensions
+, wordninja
+, unrar-cffi
+, pyqt5
+, wrapQtAppsHook
+}:
+
+buildPythonPackage rec {
+  pname = "comicTagger";
+  version = "1.5.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = lib.strings.toLower pname;
+    sha256 = "sha256-D42bGcHwzi2iT7qeTLlX5TXydqc5s+kTrWVioktwJ8s=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    pathvalidate
+    text2digits
+    pycountry
+    beautifulsoup4
+    importlib-metadata
+    natsort
+    pillow
+    py7zr
+    requests
+    thefuzz
+    typing-extensions
+    wordninja
+    unrar-cffi
+    pyqt5
+  ];
+  buildInputs = [
+  ];
+  nativeBuildInputs = [ wrapQtAppsHook ];
+
+  meta = with lib; {
+    homepage = "https://github.com/comictagger/comictagger";
+    description = "A multi-platform app for writing metadata to digital comics";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ alexnortung ];
+  };
+}
diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
new file mode 100644
index 000000000000..0c23ee87f804
--- /dev/null
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonAtLeast
+, pythonOlder
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "inflate64";
+  version = "0.3.0";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-gfuOaQ+8uS59Pmdp7Exvv6u4iq3md/YbL0yZh0U4v2Q=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    description = "provide Deflater and Inflater class to compress and decompress with Enhanced Deflate compression algorithm";
+    license = licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
new file mode 100644
index 000000000000..fd7a40660006
--- /dev/null
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "multivolumefile";
+  version = "0.2.3";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oGSNCq+8luWRmNXBfprK1+tTGr6lEDXQjOgGDcrXCdY=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/miurahr/multivolume";
+    description = "library to provide a file-object wrapping multiple files as virtually like as a single file";
+    license = licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
new file mode 100644
index 000000000000..a34b5d6744d9
--- /dev/null
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools-scm
+, pyzstd
+, inflate64
+, pybcj
+, pycryptodomex
+, brotli
+, brotlicffi
+, multivolumefile
+, texttable
+, psutil
+, pyppmd-018
+}:
+
+buildPythonPackage rec {
+  pname = "py7zr";
+  version = "0.20.0";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-InD5IvjQe7ioPSjhxX3XdXCupruHbtjrSHmgOMFJzl4=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+    pyzstd
+    pybcj
+    inflate64
+    pycryptodomex
+    brotli
+    brotlicffi
+    multivolumefile
+    texttable
+    psutil
+    pyppmd-018
+  ];
+
+  meta = with lib; {
+    homepage = "https://py7zr.readthedocs.io/en/latest/";
+    description = "7zip archive compression, decompression, encryption and decryption";
+    license = licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
new file mode 100644
index 000000000000..a765f71acd7c
--- /dev/null
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "pybcj";
+  version = "1.0.1";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-i2gu0Iyqv7fAQtS+CD4o3caSr7He/1VnER+IVQcbdcM=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    description = "python bindings with BCJ implementation by C language";
+    license = licenses.lgpl2Plus;
+  };
+}
+
diff --git a/pkgs/development/python-modules/pyppmd/018.nix b/pkgs/development/python-modules/pyppmd/018.nix
new file mode 100644
index 000000000000..54016f318e28
--- /dev/null
+++ b/pkgs/development/python-modules/pyppmd/018.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "pyppmd";
+  version = "0.18.3";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-bHTOKCEwROM6WVJ5AZ6NcVEtXYGIgm0QbfkIPyswBsQ=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    homepage = "http://github.com/miurahr/pyppmd";
+    description = "provides classes and functions for compressing and decompressing text data, using PPM compression algorithm which has several variations of implementations";
+    license = licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
new file mode 100644
index 000000000000..9e903790d16b
--- /dev/null
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "pyppmd";
+  version = "1.0.0";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-B1yb0pfjsKh9166ryn/uZoIYrL5p7MHGURBkVY3ohA8=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    homepage = "http://github.com/miurahr/pyppmd";
+    description = "provides classes and functions for compressing and decompressing text data, using PPM compression algorithm which has several variations of implementations";
+    license = licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
new file mode 100644
index 000000000000..3d716c380dfb
--- /dev/null
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyzstd";
+  version = "0.15.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-rE7atdOVU0Po9/KH5izSiCkH1GvLpLQGoen4SqKIdHI=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/animalize/pyzstd";
+    description = "Python bindings to Zstandard (zstd) compression library";
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/thefuzz/default.nix b/pkgs/development/python-modules/thefuzz/default.nix
new file mode 100644
index 000000000000..424f39b1a0e2
--- /dev/null
+++ b/pkgs/development/python-modules/thefuzz/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "thefuzz";
+  version = "0.19.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = pname;
+    sha256 = "sha256-b3Em2y8silQhKwXjp0DkX0KRxJfXXSB1Fyj2Nbt0qj0=";
+  };
+
+  doCheck = false;
+  # checkInputs = [ pytest ];
+  propagatedBuildInputs = [
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/seatgeek/thefuzz";
+    description = "Fuzzy string matching like a boss. It uses Levenshtein Distance to calculate the differences between sequences";
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/development/python-modules/unrar-cffi/default.nix b/pkgs/development/python-modules/unrar-cffi/default.nix
new file mode 100644
index 000000000000..cd748647a5c2
--- /dev/null
+++ b/pkgs/development/python-modules/unrar-cffi/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, pytest-runner
+, cffi
+}:
+
+buildPythonPackage rec {
+  pname = "unrar-cffi";
+  version = "0.2.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-nebZB8ByhyS+B6z8tHnq3yaS8QOcp88t8mirtd+vS10=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+    setuptools-scm
+    pytest-runner
+    cffi
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/keredson/wordninja";
+    description = "unrar library functionality through a zipfile-like interface";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/wordninja/default.nix b/pkgs/development/python-modules/wordninja/default.nix
new file mode 100644
index 000000000000..5acb1799f283
--- /dev/null
+++ b/pkgs/development/python-modules/wordninja/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "wordninja";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GhzH7BRq0Z1vcZQe6CrvPTEiFwDw2L+EQTbPjfedKBo=";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/keredson/wordninja";
+    description = "Probabilistically split concatenated words using NLP based on English Wikipedia unigram frequencies";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cc34e2a7f4f..f905497c7bfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25644,6 +25644,8 @@ with pkgs;
 
   comic-relief = callPackage ../data/fonts/comic-relief {};
 
+  comicTagger = python3Packages.callPackage ../applications/misc/comic-tagger { };
+
   comixcursors = callPackage ../data/icons/comixcursors {};
 
   corefonts = callPackage ../data/fonts/corefonts { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1683b28fca99..2f6edaff868d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4527,6 +4527,8 @@ in {
 
   infinity = callPackage ../development/python-modules/infinity { };
 
+  inflate64 = callPackage ../development/python-modules/inflate64 { };
+
   inflect = callPackage ../development/python-modules/inflect { };
 
   inflection = callPackage ../development/python-modules/inflection { };
@@ -5965,6 +5967,8 @@ in {
 
   multitasking = callPackage ../development/python-modules/multitasking { };
 
+  multivolumefile = callPackage ../development/python-modules/multivolumefile { };
+
   munch = callPackage ../development/python-modules/munch { };
 
   munkres = callPackage ../development/python-modules/munkres { };
@@ -6351,6 +6355,8 @@ in {
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
 
+  py7zr = callPackage ../development/python-modules/py7zr { };
+
   python-nvd3 = callPackage ../development/python-modules/python-nvd3 { };
 
   py-deprecate = callPackage ../development/python-modules/py-deprecate { };
@@ -7114,6 +7120,8 @@ in {
 
   pyzbar = callPackage ../development/python-modules/pyzbar { };
 
+  pyzstd = callPackage ../development/python-modules/pyzstd { };
+
   pkutils = callPackage ../development/python-modules/pkutils { };
 
   plac = callPackage ../development/python-modules/plac { };
@@ -7526,6 +7534,8 @@ in {
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
+  pybcj = callPackage ../development/python-modules/pybcj { };
+
   pybids = callPackage ../development/python-modules/pybids { };
 
   pybigwig = callPackage ../development/python-modules/pybigwig { };
@@ -8320,6 +8330,10 @@ in {
 
   pyppeteer = callPackage ../development/python-modules/pyppeteer { };
 
+  pyppmd = callPackage ../development/python-modules/pyppmd { };
+
+  pyppmd-018 = callPackage ../development/python-modules/pyppmd/018.nix { };
+
   pypresence = callPackage ../development/python-modules/pypresence { };
 
   pyprind = callPackage ../development/python-modules/pyprind { };
@@ -11020,6 +11034,8 @@ in {
     cudnnSupport = false;
   };
 
+  thefuzz = callPackage ../development/python-modules/thefuzz { };
+
   thermobeacon-ble = callPackage ../development/python-modules/thermobeacon-ble { };
 
   thermopro-ble = callPackage ../development/python-modules/thermopro-ble { };
@@ -11505,6 +11521,8 @@ in {
 
   unrardll = callPackage ../development/python-modules/unrardll { };
 
+  unrar-cffi = callPackage ../development/python-modules/unrar-cffi { };
+
   unrpa = callPackage ../development/python-modules/unrpa { };
 
   untangle = callPackage ../development/python-modules/untangle { };
@@ -11895,6 +11913,8 @@ in {
 
   wordfreq = callPackage ../development/python-modules/wordfreq { };
 
+  wordninja = callPackage ../development/python-modules/wordninja { };
+
   worldengine = callPackage ../development/python-modules/worldengine { };
 
   wrapio = callPackage ../development/python-modules/wrapio { };
