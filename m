From: "Aaron VonderHaar" <gruen0aermel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maloja: init at 3.1.5
Date: Mon, 09 Oct 2023 19:02:18 +0000
Message-ID: <260046.patch.f4a6d9f01d74@nixpkgs.nixlore.dev>
In-Reply-To: <260046@nixpkgs.nixlore.dev>
References: <260046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260046/commits/f4a6d9f01d7492fbd4317eab0689319d59803872
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/krateng/maloja
---
 .../python-modules/doreah/default.nix         | 33 +++++++++++++++
 .../python-modules/maloja/default.nix         | 40 +++++++++++++++++++
 .../python-modules/nimrodel/default.nix       | 31 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  6 +++
 5 files changed, 112 insertions(+)
 create mode 100644 pkgs/development/python-modules/doreah/default.nix
 create mode 100644 pkgs/development/python-modules/maloja/default.nix
 create mode 100644 pkgs/development/python-modules/nimrodel/default.nix

diff --git a/pkgs/development/python-modules/doreah/default.nix b/pkgs/development/python-modules/doreah/default.nix
new file mode 100644
index 000000000000..a98dc0877ac0
--- /dev/null
+++ b/pkgs/development/python-modules/doreah/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonPackage, fetchPypi, flit-core
+, beautifulsoup4, jinja2, lxml, mechanicalsoup, pyyaml, requests
+}:
+
+buildPythonPackage rec {
+  pname = "doreah";
+  version = "1.9.4";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zl84SJJV4ne6AeJgUtxkSQnnV5FyG36zbuBLS7YhtnY=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+  propagatedBuildInputs = [
+    beautifulsoup4
+    jinja2
+    lxml
+    mechanicalsoup
+    pyyaml
+    requests
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/krateng/doreah";
+    description = "A collection of useful tools used in krateng's Python projects";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ avh4 ];
+  };
+}
diff --git a/pkgs/development/python-modules/maloja/default.nix b/pkgs/development/python-modules/maloja/default.nix
new file mode 100644
index 000000000000..134e5ed091cc
--- /dev/null
+++ b/pkgs/development/python-modules/maloja/default.nix
@@ -0,0 +1,40 @@
+{ lib, buildPythonPackage, fetchPypi, flit-core
+, bottle, datauri, doreah, jinja2, lru-dict, nimrodel
+, psutil, requests, setproctitle, sqlalchemy, waitress,
+}:
+
+buildPythonPackage rec {
+  pname = "maloja";
+  version = "3.1.5";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "malojaserver";
+    inherit version;
+    hash = "sha256-n6qT/Xy5d5OP8wVMYUjyRLel89LldV3qIaTVuEVsRDs=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+  propagatedBuildInputs = [
+    bottle
+    datauri
+    doreah
+    jinja2
+    lru-dict
+    nimrodel
+    psutil
+    requests
+    setproctitle
+    sqlalchemy
+    waitress
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/krateng/maloja";
+    description = "Self-hosted music scrobble database";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ avh4 ];
+  };
+}
diff --git a/pkgs/development/python-modules/nimrodel/default.nix b/pkgs/development/python-modules/nimrodel/default.nix
new file mode 100644
index 000000000000..90769afde81a
--- /dev/null
+++ b/pkgs/development/python-modules/nimrodel/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonPackage, fetchPypi, flit-core
+, bottle, doreah, parse, waitress
+}:
+
+buildPythonPackage rec {
+  pname = "nimrodel";
+  version = "0.8.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-f9XVuvMXMAgqlDyDsZTF7Afquj9L/0U/4xVsN+VgtW0=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+  propagatedBuildInputs = [
+    bottle
+    doreah
+    parse
+    waitress
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/krateng/nimrodel";
+    description = "A simple Bottle.py-wrapper to provide HTTP API access to any python object";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ avh4 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa6d3e35a8c..e10fdfb07f7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5927,6 +5927,8 @@ with pkgs;
 
   maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
 
+  maloja = with python3Packages; toPythonApplication maloja;
+
   mandown = callPackage ../tools/misc/mandown { };
 
   mantra = callPackage ../tools/security/mantra { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 789abd0da23b..776fdbd57884 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3222,6 +3222,8 @@ self: super: with self; {
 
   dopy = callPackage ../development/python-modules/dopy { };
 
+  doreah = callPackage ../development/python-modules/doreah { };
+
   dotty-dict = callPackage ../development/python-modules/dotty-dict { };
 
   dot2tex = callPackage ../development/python-modules/dot2tex {
@@ -6465,6 +6467,8 @@ self: super: with self; {
 
   malduck= callPackage ../development/python-modules/malduck { };
 
+  maloja = callPackage ../development/python-modules/maloja { };
+
   managesieve = callPackage ../development/python-modules/managesieve { };
 
   mandown = callPackage ../development/python-modules/mandown { };
@@ -8014,6 +8018,8 @@ self: super: with self; {
 
   nimfa = callPackage ../development/python-modules/nimfa { };
 
+  nimrodel = callPackage ../development/python-modules/nimrodel { };
+
   nine = callPackage ../development/python-modules/nine { };
 
   ninja = callPackage ../development/python-modules/ninja { inherit (pkgs) ninja; };
