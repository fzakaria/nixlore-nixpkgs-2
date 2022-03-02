From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maloja: init at 2.14.6
Date: Wed, 02 Mar 2022 22:22:31 +0000
Message-ID: <162546.patch.558bc8de19e2@nixpkgs.nixlore.dev>
In-Reply-To: <162546@nixpkgs.nixlore.dev>
References: <162546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162546/commits/558bc8de19e26de0937e6cd45a8e84a65721c405
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doreah/default.nix         | 25 +++++++++++++
 .../python-modules/lesscpy/default.nix        | 24 ++++++++++++
 .../python-modules/lru-dict/default.nix       | 22 +++++++++++
 .../python-modules/nimrodel/default.nix       | 22 +++++++++++
 pkgs/servers/maloja/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            | 10 +++++
 7 files changed, 142 insertions(+)
 create mode 100644 pkgs/development/python-modules/doreah/default.nix
 create mode 100644 pkgs/development/python-modules/lesscpy/default.nix
 create mode 100644 pkgs/development/python-modules/lru-dict/default.nix
 create mode 100644 pkgs/development/python-modules/nimrodel/default.nix
 create mode 100644 pkgs/servers/maloja/default.nix

diff --git a/pkgs/development/python-modules/doreah/default.nix b/pkgs/development/python-modules/doreah/default.nix
new file mode 100644
index 000000000000..ce668c663ce3
--- /dev/null
+++ b/pkgs/development/python-modules/doreah/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi, lxml, beautifulsoup4, jinja2, pyyaml, requests, MechanicalSoup, parse }:
+
+buildPythonPackage rec {
+  pname = "doreah";
+  version = "1.7.2";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    sha256 = "sha256-0gP06ZgKAjHFnYvVkmH9tID7SyMapyg9+O6QP9Xac9Q=";
+  };
+
+  propagatedBuildInputs = [ lxml beautifulsoup4 jinja2 pyyaml requests MechanicalSoup parse ];
+
+  pythonImportsCheck = [ "doreah" ];
+
+  meta = with lib; {
+    description = "Personal package of helpful utilities";
+    homepage = "https://github.com/krateng/doreah/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sohalt ];
+  };
+}
diff --git a/pkgs/development/python-modules/lesscpy/default.nix b/pkgs/development/python-modules/lesscpy/default.nix
new file mode 100644
index 000000000000..4a46c1376d29
--- /dev/null
+++ b/pkgs/development/python-modules/lesscpy/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, six, ply, nose, flake8 }:
+
+buildPythonPackage rec {
+  pname = "lesscpy";
+  version = "0.14.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7b664f60818a16afa8cc9f1dd6d9b17f944e0ce94e50787d76f81bc7a8648cce";
+  };
+
+  buildInputs = [ nose flake8 ];
+
+  propagatedBuildInputs = [ six ply ];
+
+  pythonImportsCheck = [ "lesscpy" ];
+
+  meta = with lib; {
+    description = "Python LESS compiler";
+    homepage = "https://github.com/lesscpy/lesscpy/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sohalt ];
+  };
+}
diff --git a/pkgs/development/python-modules/lru-dict/default.nix b/pkgs/development/python-modules/lru-dict/default.nix
new file mode 100644
index 000000000000..9c60d6dc89c4
--- /dev/null
+++ b/pkgs/development/python-modules/lru-dict/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "lru-dict";
+  version = "1.1.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "365457660e3d05b76f1aba3e0f7fedbfcd6528e97c5115a351ddd0db488354cc";
+  };
+
+  propagatedBuildInputs = [ ];
+
+  pythonImportsCheck = [ "lru" ];
+
+  meta = with lib; {
+    description = "A fast and memory efficient LRU cache for Python";
+    homepage = "https://github.com/amitdev/lru-dict/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sohalt ];
+  };
+}
diff --git a/pkgs/development/python-modules/nimrodel/default.nix b/pkgs/development/python-modules/nimrodel/default.nix
new file mode 100644
index 000000000000..ab7309a6d4c5
--- /dev/null
+++ b/pkgs/development/python-modules/nimrodel/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, bottle, waitress, doreah }:
+
+buildPythonPackage rec {
+  pname = "nimrodel";
+  version = "0.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-eYCdrnILi1s+YWREQa2ihRLn2+P1+cSbQccfUujRJD8=";
+  };
+
+  propagatedBuildInputs = [ bottle waitress doreah];
+
+  pythonImportsCheck = [ "nimrodel" ];
+
+  meta = with lib; {
+    description = "Bottle-wrapper to make python objects accessible via HTTP API";
+    homepage = "https://github.com/krateng/nimrodel/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sohalt ];
+  };
+}
diff --git a/pkgs/servers/maloja/default.nix b/pkgs/servers/maloja/default.nix
new file mode 100644
index 000000000000..562b2fac1128
--- /dev/null
+++ b/pkgs/servers/maloja/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, lib, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "malojaserver";
+  version = "2.14.6";
+  format = "wheel";
+
+  #src = fetchFromGitHub {
+  #  owner = "krateng";
+  #  repo = "maloja";
+  #  rev = "v${version}";
+  #  sha256 = "sha256-i/J9iRdcOh0ttXU+nSbsiJUkobkrEEnWHxXCNcJe1kQ=";
+  #};
+  src = python3Packages.fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    sha256 = "sha256-Gd+UMOU9oDhzjpaoAKHio/6Wnl/OrnYqBHXmjkhhhII=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    css-html-js-minify
+    doreah
+    lru-dict
+    nimrodel
+    setproctitle
+    psutil
+  ];
+
+  meta = with lib; {
+    description = "Self-hosted music scrobble database to create personal listening statistics and charts";
+    homepage    = "https://github.com/krateng/maloja";
+    license     = with licenses; [gpl3];
+    maintainers = with maintainers; [ sohalt ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c49c8cbc5f8..6e7c13a5ea72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21311,6 +21311,8 @@ with pkgs;
 
   matrix-alertmanager = callPackage ../servers/monitoring/matrix-alertmanager { };
 
+  maloja = callPackage ../servers/maloja { };
+
   mattermost = callPackage ../servers/mattermost { };
   matterircd = callPackage ../servers/mattermost/matterircd.nix { };
   matterbridge = callPackage ../servers/matterbridge { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7f59aea3b45..e73a9734fb1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2452,6 +2452,8 @@ in {
 
   downloader-cli = callPackage ../development/python-modules/downloader-cli { };
 
+  doreah = callPackage ../development/python-modules/doreah { };
+
   dparse = callPackage ../development/python-modules/dparse { };
 
   dpath = callPackage ../development/python-modules/dpath { };
@@ -4553,6 +4555,8 @@ in {
 
   lektor = callPackage ../development/python-modules/lektor { };
 
+  lesscpy = callPackage ../development/python-modules/lesscpy { };
+
   leveldb = callPackage ../development/python-modules/leveldb { };
 
   levenshtein = callPackage ../development/python-modules/levenshtein { };
@@ -4823,6 +4827,10 @@ in {
 
   luddite = callPackage ../development/python-modules/luddite { };
 
+  lru-dict = callPackage ../development/python-modules/lru-dict { };
+
+  lsi = callPackage ../development/python-modules/lsi { };
+
   ludios_wpull = callPackage ../development/python-modules/ludios_wpull { };
 
   luftdaten = callPackage ../development/python-modules/luftdaten { };
@@ -5478,6 +5486,8 @@ in {
 
   nimfa = callPackage ../development/python-modules/nimfa { };
 
+  nimrodel = callPackage ../development/python-modules/nimrodel { };
+
   nine = callPackage ../development/python-modules/nine { };
 
   nipy = callPackage ../development/python-modules/nipy { };
