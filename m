From: "Juan Pablo Gomez Uribe" <juan_pablo_gomez@epam.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] * GitPython: add python2 support. * Venusian: add python2 support. * Uritools: add python2 support. * Sphinxcontrib-blockdiag: add python2 support. * Protobuf: add 3.3.0 version derivation * Tremor: Fix repository which was moved to GitLab
Date: Tue, 25 Aug 2020 10:35:26 +0000
Message-ID: <96262.patch.fab9387b0e9e@nixpkgs.nixlore.dev>
In-Reply-To: <96262@nixpkgs.nixlore.dev>
References: <96262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96262/commits/fab9387b0e9eda2e5880f998252870b719ac7399
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.3.nix   |  6 ++++
 pkgs/development/libraries/tremor/default.nix |  4 +--
 .../python-modules/GitPython/2.nix            | 32 +++++++++++++++++
 .../sphinxcontrib-blockdiag/1.nix             | 36 +++++++++++++++++++
 .../development/python-modules/uritools/2.nix | 20 +++++++++++
 .../development/python-modules/venusian/2.nix | 29 +++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +++++++---
 7 files changed, 140 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/protobuf/3.3.nix
 create mode 100644 pkgs/development/python-modules/GitPython/2.nix
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-blockdiag/1.nix
 create mode 100644 pkgs/development/python-modules/uritools/2.nix
 create mode 100644 pkgs/development/python-modules/venusian/2.nix

diff --git a/pkgs/development/libraries/protobuf/3.3.nix b/pkgs/development/libraries/protobuf/3.3.nix
new file mode 100644
index 000000000000..b5c0bdbc3d6a
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/3.3.nix
@@ -0,0 +1,6 @@
+{ callPackage, ... }:
+
+callPackage ./generic-v3.nix {
+  version = "3.3.0";
+  sha256 = "0qlvpsmqgh9nw0k4zrxlxf75pafi3p0ahz99v6761b903y8qyv4i";
+}
diff --git a/pkgs/development/libraries/tremor/default.nix b/pkgs/development/libraries/tremor/default.nix
index 91b6d2cb1674..3303fe42a325 100644
--- a/pkgs/development/libraries/tremor/default.nix
+++ b/pkgs/development/libraries/tremor/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation {
   name = "tremor-unstable-2018-03-16";
 
   src = fetchgit {
-    url = https://git.xiph.org/tremor.git;
+    url = https://gitlab.xiph.org/xiph/tremor.git;
     rev = "562307a4a7082e24553f3d2c55dab397a17c4b4f";
     sha256 = "0m07gq4zfgigsiz8b518xyb19v7qqp76qmp7lb262825vkqzl3zq";
   };
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = https://xiph.org/tremor/;
+    homepage = https://xiph.org/vorbis/;
     description = "Fixed-point version of the Ogg Vorbis decoder";
     license = stdenv.lib.licenses.bsd3;
     platforms = stdenv.lib.platforms.unix;
diff --git a/pkgs/development/python-modules/GitPython/2.nix b/pkgs/development/python-modules/GitPython/2.nix
new file mode 100644
index 000000000000..3a0d59b02136
--- /dev/null
+++ b/pkgs/development/python-modules/GitPython/2.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonPackage, fetchPypi, isPy3k, substituteAll, git, gitdb2, mock, nose, ddt }:
+
+buildPythonPackage rec {
+  version = "2.1.15";
+  pname = "GitPython";
+  disabled = isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ip1j6jalj6adz0f8r5axdjwnmzqmadypm6v8v8jyyx9hbc3i343";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./hardcode-git-path.patch;
+      inherit git;
+    })
+  ];
+
+  checkInputs = [ nose ] ++ lib.optional isPy3k mock;
+  propagatedBuildInputs = [ gitdb2 ddt ];
+
+  # Tests require a git repo
+  doCheck = false;
+
+  meta = {
+    description = "Python Git Library";
+    maintainers = [ ];
+    homepage = https://github.com/gitpython-developers/GitPython;
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/sphinxcontrib-blockdiag/1.nix b/pkgs/development/python-modules/sphinxcontrib-blockdiag/1.nix
new file mode 100644
index 000000000000..1eeb40ddbc22
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-blockdiag/1.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python
+, mock
+, sphinx-testing
+, sphinx
+, blockdiag
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-blockdiag";
+  version = "1.5.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1w7q2hhpzk159wd35hlbwkh80hnglqa475blcd9vjwpkv1kgkpvw";
+  };
+
+  buildInputs = [ mock sphinx-testing ];
+  propagatedBuildInputs = [ sphinx blockdiag ];
+
+  # Seems to look for files in the wrong dir
+  doCheck = false;
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s tests
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Sphinx blockdiag extension";
+    homepage = "https://github.com/blockdiag/sphinxcontrib-blockdiag";
+    maintainers = with maintainers; [ nand0p ];
+    license = licenses.bsd2;
+  };
+
+}
diff --git a/pkgs/development/python-modules/uritools/2.nix b/pkgs/development/python-modules/uritools/2.nix
new file mode 100644
index 000000000000..46935cf80036
--- /dev/null
+++ b/pkgs/development/python-modules/uritools/2.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k, ipaddress }:
+
+buildPythonPackage rec {
+  pname = "uritools";
+  version = "2.2.0";
+  disabled = isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0awyz44yqpll6wwirii7awzr6parzjh9np8vh62zsm5dmwyf5s40";
+  };
+
+  propagatedBuildInputs = [ ipaddress ];
+
+  meta = with stdenv.lib; {
+    description = "RFC 3986 compliant, Unicode-aware, scheme-agnostic replacement for urlparse";
+    license = licenses.mit;
+    maintainers = [ maintainers.rvolosatovs ];
+  };
+}
diff --git a/pkgs/development/python-modules/venusian/2.nix b/pkgs/development/python-modules/venusian/2.nix
new file mode 100644
index 000000000000..b1667e0443ba
--- /dev/null
+++ b/pkgs/development/python-modules/venusian/2.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pytestcov
+}:
+
+buildPythonPackage rec {
+  pname = "venusian";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0i012bf3d30kq13zjr45fxvn7a99jdjw4ica9kzaiw96hh1myi5k";
+  };
+
+  checkInputs = [ pytest pytestcov ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A library for deferring decorator actions";
+    homepage = https://pylonsproject.org/;
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f67d9f084403..cb12bcb47af9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2698,7 +2698,10 @@ in {
 
   gitdb2 = callPackage ../development/python-modules/gitdb2 { };
 
-  GitPython = callPackage ../development/python-modules/GitPython { };
+  GitPython = if isPy3k then
+                callPackage ../development/python-modules/GitPython { }
+              else
+                callPackage ../development/python-modules/GitPython/2.nix { };
 
   git-annex-adapter = callPackage ../development/python-modules/git-annex-adapter {
     inherit (pkgs.gitAndTools) git-annex;
@@ -3227,7 +3230,10 @@ in {
 
   validate-email = callPackage ../development/python-modules/validate-email { };
 
-  venusian = callPackage ../development/python-modules/venusian { };
+  venusian = if isPy27 then
+               callPackage ../development/python-modules/venusian/2.nix { }
+             else
+               callPackage ../development/python-modules/venusian { };
 
   chameleon = callPackage ../development/python-modules/chameleon { };
 
@@ -5676,7 +5682,10 @@ in {
 
   umemcache = callPackage ../development/python-modules/umemcache {};
 
-  uritools = callPackage ../development/python-modules/uritools { };
+  uritools = if isPy3k then
+               callPackage ../development/python-modules/uritools { }
+             else
+               callPackage ../development/python-modules/uritools/2.nix { };
 
   update_checker = callPackage ../development/python-modules/update_checker {};
 
@@ -5975,7 +5984,8 @@ in {
 
   sphinx_rtd_theme = callPackage ../development/python-modules/sphinx_rtd_theme { };
 
-  sphinxcontrib-blockdiag = callPackage ../development/python-modules/sphinxcontrib-blockdiag { };
+  sphinxcontrib-blockdiag = if isPy3k then callPackage ../development/python-modules/sphinxcontrib-blockdiag { }
+                            else callPackage ../development/python-modules/sphinxcontrib-blockdiag/1.nix { };
 
   sphinxcontrib-openapi = callPackage ../development/python-modules/sphinxcontrib-openapi { };
 
@@ -7038,3 +7048,4 @@ in {
 });
 
 in fix' (extends overrides packages)
+
