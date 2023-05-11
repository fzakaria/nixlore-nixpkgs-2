From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Implement backgroundremover
Date: Thu, 11 May 2023 13:52:44 +0000
Message-ID: <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
In-Reply-To: <231295@nixpkgs.nixlore.dev>
References: <231295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231295/commits/4e65c7b0a6e0fd1a8c004ce71fe86c57d79f9e4e
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../backgroundremover/default.nix             | 53 +++++++++++++++++++
 .../python-modules/commandlines/default.nix   | 21 ++++++++
 .../python-modules/hsh/default.nix            | 23 ++++++++
 .../python-modules/pymatting/default.nix      | 26 +++++++++
 pkgs/top-level/python-packages.nix            |  8 +++
 6 files changed, 137 insertions(+)
 create mode 100644 pkgs/development/python-modules/backgroundremover/default.nix
 create mode 100644 pkgs/development/python-modules/commandlines/default.nix
 create mode 100644 pkgs/development/python-modules/hsh/default.nix
 create mode 100644 pkgs/development/python-modules/pymatting/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ac5164d4f86..8803e1b5ea35 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7076,6 +7076,12 @@
     githubId = 5579359;
     name = "Jason Yundt";
   };
+  jayrovacsek = {
+    email = "nixpkgs@jay.rovacsek.com";
+    name = "Jay Rovacsek";
+    github = "JayRovacsek";
+    githubId = 29395089;
+  };
   jb55 = {
     email = "jb55@jb55.com";
     github = "jb55";
diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
new file mode 100644
index 000000000000..a6e442c163d2
--- /dev/null
+++ b/pkgs/development/python-modules/backgroundremover/default.nix
@@ -0,0 +1,53 @@
+{ buildPythonPackage, fetchPypi, lib, certifi, charset-normalizer, ffmpeg-python
+, filelock, filetype, hsh, idna, more-itertools, moviepy, numpy, pillow
+, pymatting, pysocks, requests, scikitimage, scipy, six, torch, torchvision
+, tqdm, urllib3, waitress, gdown }:
+buildPythonPackage rec {
+  pname = "backgroundremover";
+  name = pname;
+  version = "0.2.1";
+
+  meta = with lib; {
+    description =
+      "BackgroundRemover is a command line tool to remove background from image and video, made by nadermx to power https://BackgroundRemoverAI.com";
+    platforms = platforms.all;
+    homepage = "https://github.com/nadermx/backgroundremover";
+    downloadPage = "https://github.com/nadermx/backgroundremover/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jayrovacsek ];
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    charset-normalizer
+    ffmpeg-python
+    filelock
+    filetype
+    hsh
+    idna
+    more-itertools
+    moviepy
+    numpy
+    pillow
+    pymatting
+    pysocks
+    requests
+    scikitimage
+    scipy
+    six
+    torch
+    torchvision
+    tqdm
+    urllib3
+    waitress
+    gdown
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hh+NSFy2NgvgpsnTcFORzFfW4ZxX96nP4u9O+OpZw7Y=";
+  };
+
+  doCheck = false;
+
+}
diff --git a/pkgs/development/python-modules/commandlines/default.nix b/pkgs/development/python-modules/commandlines/default.nix
new file mode 100644
index 000000000000..d710a86fa64e
--- /dev/null
+++ b/pkgs/development/python-modules/commandlines/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "commandlines";
+  name = pname;
+  version = "0.4.1";
+
+  meta = with lib; {
+    description =
+      "Commandlines is a Python library for command line application development that supports command line argument parsing";
+    platforms = platforms.all;
+    homepage = "https://github.com/chrissimpkins/commandlines";
+    downloadPage = "https://github.com/chrissimpkins/commandlines/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jayrovacsek ];
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hrZQt4RwrJWWbXsanSFcFlkbzLNLKK4ruQJsO0Fm/WQ=";
+  };
+}
diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
new file mode 100644
index 000000000000..637a2300dd14
--- /dev/null
+++ b/pkgs/development/python-modules/hsh/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, commandlines }:
+buildPythonPackage rec {
+  pname = "hsh";
+  name = pname;
+  version = "1.1.0";
+
+  meta = with lib; {
+    description =
+      "hsh is a cross-platform command line application that generates file hash digests and performs file integrity checks via file hash digest comparisons.";
+    platforms = platforms.all;
+    homepage = "https://github.com/chrissimpkins/hsh";
+    downloadPage = "https://github.com/chrissimpkins/hsh/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jayrovacsek ];
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-wE5DrFOP6vsCnbo8SXIgenBPX83w7icevd3QPZa134U=";
+  };
+
+  propagatedBuildInputs = [ commandlines ];
+}
diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
new file mode 100644
index 000000000000..df37de58b08c
--- /dev/null
+++ b/pkgs/development/python-modules/pymatting/default.nix
@@ -0,0 +1,26 @@
+{ buildPythonPackage, fetchPypi, lib, numpy
+, pillow, numba, scipy }:
+buildPythonPackage rec {
+  pname = "PyMatting";
+  name = pname;
+  version = "1.1.8";
+
+  meta = with lib; {
+    description = "PyMatting: A Python Library for Alpha Matting";
+    platforms = platforms.all;
+    homepage = "https://github.com/pymatting/pymatting";
+    downloadPage = "https://github.com/pymatting/pymatting/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jayrovacsek ];
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-pzUI7wh0mWgx39KE47xjFRoJSE14n9EO3AP0mzFTKsw=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [ numpy pillow numba scipy ];
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6240d9eec3..779d57d44cb8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1135,6 +1135,8 @@ self: super: with self; {
 
   bambi = callPackage ../development/python-modules/bambi { };
 
+  backgroundremover = callPackage ../development/python-modules/backgroundremover { };
+
   pad4pi = callPackage ../development/python-modules/pad4pi { };
 
   pulumi = callPackage ../development/python-modules/pulumi { inherit (pkgs) pulumi; };
@@ -1995,6 +1997,8 @@ self: super: with self; {
 
   comm = callPackage ../development/python-modules/comm { };
 
+  commandlines = callPackage ../development/python-modules/commandlines { };
+
   commandparse = callPackage ../development/python-modules/commandparse { };
 
   commentjson = callPackage ../development/python-modules/commentjson { };
@@ -4575,6 +4579,8 @@ self: super: with self; {
 
   hsaudiotag3k = callPackage ../development/python-modules/hsaudiotag3k { };
 
+  hsh = callPackage ../development/python-modules/hsh { };
+
   hsluv = callPackage ../development/python-modules/hsluv { };
 
   hstspreload = callPackage ../development/python-modules/hstspreload { };
@@ -8701,6 +8707,8 @@ self: super: with self; {
 
   pymatgen-lammps = callPackage ../development/python-modules/pymatgen-lammps { };
 
+  pymatting = callPackage ../development/python-modules/pymatting { };
+
   pymaven-patch = callPackage ../development/python-modules/pymaven-patch { };
 
   pymavlink = callPackage ../development/python-modules/pymavlink { };
