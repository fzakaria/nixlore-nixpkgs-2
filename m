From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] debtcollector: init at 2.2.0
Date: Sat, 29 Aug 2020 17:39:13 +0000
Message-ID: <96624.patch.b33606c79e58@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/b33606c79e58e998ef222eae901ecc594458ff2f
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/debtcollector/default.nix  | 53 +++++++++++++++++++
 .../tox-pass-system-pythonpath.patch          | 11 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/debtcollector/default.nix
 create mode 100644 pkgs/development/python-modules/debtcollector/tox-pass-system-pythonpath.patch

diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
new file mode 100644
index 000000000000..30f88cf83fb9
--- /dev/null
+++ b/pkgs/development/python-modules/debtcollector/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pbr
+, six
+, wrapt
+
+, doc8
+, fixtures
+}:
+
+buildPythonPackage rec {
+  pname = "debtcollector";
+  version = "2.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ab8ic9bk644i8134z044kpcf6pvawqf4rq4xgv1p11msbs82ybq";
+  };
+
+  patches = [ ./tox-pass-system-pythonpath.patch ];
+
+  propagatedBuildInputs = [
+    pbr
+    six
+    wrapt
+  ];
+
+  checkInputs = [
+    doc8
+    fixtures
+  ];
+
+  # Circular dependencies on stestr, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python library to collect your technical debt";
+    license = licenses.asl20;
+    longDescription = ''
+      A collection of Python deprecation patterns and strategies that help you
+      collect your technical debt in a non-destructive manner. The goal of this
+      library is to provide well documented developer facing deprecation
+      patterns that start of with a basic set and can expand into a larger set
+      of patterns as time goes on. The desired output of these patterns is to
+      apply the warnings module to emit DeprecationWarning or
+      PendingDeprecationWarning or similar derivative to developers using
+      libraries (or potentially applications) about future deprecations.
+    '';
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/debtcollector/tox-pass-system-pythonpath.patch b/pkgs/development/python-modules/debtcollector/tox-pass-system-pythonpath.patch
new file mode 100644
index 000000000000..cc2cb80e1a5b
--- /dev/null
+++ b/pkgs/development/python-modules/debtcollector/tox-pass-system-pythonpath.patch
@@ -0,0 +1,11 @@
+diff -ur a/tox.ini b/tox.ini
+--- a/tox.ini	2020-09-02 15:25:55.642778420 +0200
++++ b/tox.ini	2020-09-02 15:26:37.941018870 +0200
+@@ -5,6 +5,7 @@
+ ignore_basepython_conflict = true
+ 
+ [testenv]
++passenv = PYTHONPATH
+ basepython = python3
+ whitelist_externals =
+   find
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac34ebe76e46..d1964bfdaba4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1451,6 +1451,8 @@ in {
 
   debian = callPackage ../development/python-modules/debian { };
 
+  debtcollector = disabledIf (pythonOlder "3.6") (callPackage ../development/python-modules/debtcollector { });
+
   debts = callPackage ../development/python-modules/debts { };
 
   debugpy = callPackage ../development/python-modules/debugpy { };
