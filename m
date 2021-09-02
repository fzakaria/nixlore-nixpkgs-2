From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gixy: use toPythonApplication
Date: Thu, 02 Sep 2021 10:45:54 +0000
Message-ID: <136456.patch.a53b4cdbab50@nixpkgs.nixlore.dev>
In-Reply-To: <136456@nixpkgs.nixlore.dev>
References: <136456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136456/commits/a53b4cdbab50b739978cec9d5cddcac53aced719
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gixy/default.nix           | 53 +++++++++++++++++++
 pkgs/tools/admin/gixy/default.nix             | 43 ---------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 56 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/gixy/default.nix
 delete mode 100644 pkgs/tools/admin/gixy/default.nix

diff --git a/pkgs/development/python-modules/gixy/default.nix b/pkgs/development/python-modules/gixy/default.nix
new file mode 100644
index 000000000000..c9dcd82dd79a
--- /dev/null
+++ b/pkgs/development/python-modules/gixy/default.nix
@@ -0,0 +1,53 @@
+{ lib, fetchFromGitHub, buildPythonPackage
+, pythonAtLeast
+, isPy27
+, nose
+, cached-property
+, configargparse
+, jinja2
+, pyparsing
+, six }:
+
+buildPythonPackage rec {
+  pname = "gixy";
+  version = "0.1.20";
+
+  # package is only compatible with python 2.7 and 3.5+
+  disabled = !(pythonAtLeast "3.5" || isPy27);
+
+  # fetching from GitHub because the PyPi source is missing the tests
+  src = fetchFromGitHub {
+    owner = "yandex";
+    repo = "gixy";
+    rev = "v${version}";
+    sha256 = "14arz3fjidb8z37m08xcpih1391varj8s0v3gri79z3qb4zq5k6b";
+  };
+
+  postPatch = ''
+    sed -ie '/argparse/d' setup.py
+  '';
+
+  checkInputs = [
+    nose
+  ];
+
+  propagatedBuildInputs = [
+    cached-property
+    configargparse
+    jinja2
+    pyparsing
+    six
+  ];
+
+  meta = with lib; {
+    description = "Nginx configuration static analyzer";
+    longDescription = ''
+      Gixy is a tool to analyze Nginx configuration.
+      The main goal of Gixy is to prevent security misconfiguration and automate flaw detection.
+    '';
+    homepage = "https://github.com/yandex/gixy";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.willibutz ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
deleted file mode 100644
index 65ca85b463e9..000000000000
--- a/pkgs/tools/admin/gixy/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, fetchFromGitHub, python3 }:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gixy";
-  version = "0.1.20";
-
-  # package is only compatible with python 2.7 and 3.5+
-  disabled = with python3.pkgs; !(pythonAtLeast "3.5" || isPy27);
-
-  # fetching from GitHub because the PyPi source is missing the tests
-  src = fetchFromGitHub {
-    owner = "yandex";
-    repo = "gixy";
-    rev = "v${version}";
-    sha256 = "14arz3fjidb8z37m08xcpih1391varj8s0v3gri79z3qb4zq5k6b";
-  };
-
-  postPatch = ''
-    sed -ie '/argparse/d' setup.py
-  '';
-
-  propagatedBuildInputs = with python3.pkgs; [
-    cached-property
-    configargparse
-    pyparsing
-    jinja2
-    nose
-    setuptools
-    six
-  ];
-
-  meta = with lib; {
-    description = "Nginx configuration static analyzer";
-    longDescription = ''
-      Gixy is a tool to analyze Nginx configuration.
-      The main goal of Gixy is to prevent security misconfiguration and automate flaw detection.
-    '';
-    homepage = "https://github.com/yandex/gixy";
-    license = licenses.mpl20;
-    maintainers = [ maintainers.willibutz ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3597b93ea47d..141b24ecba09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2833,7 +2833,7 @@ with pkgs;
 
   gitjacker = callPackage ../tools/security/gitjacker { };
 
-  gixy = callPackage ../tools/admin/gixy { };
+  gixy = with python3Packages; toPythonApplication gixy;
 
   glpaper = callPackage ../development/tools/glpaper { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ef3b52af0a4..81a7c72acf32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2949,6 +2949,8 @@ in {
 
   git-sweep = callPackage ../development/python-modules/git-sweep { };
 
+  gixy = callPackage ../development/python-modules/gixy { };
+
   glances-api = callPackage ../development/python-modules/glances-api { };
 
   glasgow = callPackage ../development/python-modules/glasgow { };
