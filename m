From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] oslo-serialization: init at 4.0.0
Date: Sat, 29 Aug 2020 17:39:18 +0000
Message-ID: <96624.patch.6ad8bfbb2ec5@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/6ad8bfbb2ec5768e50415475220ec5745ef7b17c
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oslo-serialization/default.nix            | 47 +++++++++++++++++++
 .../tox-pass-system-pythonpath.patch          | 11 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-serialization/default.nix
 create mode 100644 pkgs/development/python-modules/oslo-serialization/tox-pass-system-pythonpath.patch

diff --git a/pkgs/development/python-modules/oslo-serialization/default.nix b/pkgs/development/python-modules/oslo-serialization/default.nix
new file mode 100644
index 000000000000..0d17901e4e1e
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-serialization/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, msgpack
+, oslo-utils
+, pbr
+, pytz
+
+, bandit
+, coverage
+}:
+
+buildPythonPackage rec {
+  pname = "oslo-serialization";
+  version = "4.0.0";
+
+  src = fetchPypi {
+    pname = "oslo.serialization";
+    inherit version;
+    sha256 = "0q58am92m53ax4mszsb00xdmxbmnynawhvp8ncn2hr753cbxyrgl";
+  };
+
+  patches = [ ./tox-pass-system-pythonpath.patch ];
+
+  propagatedBuildInputs = [
+    msgpack
+    oslo-utils
+    pbr
+    pytz
+  ];
+
+  # Circular dependencies on oslotest, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  checkInputs = [
+    bandit
+    coverage
+  ];
+
+  # Needs internet connection
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Oslo Serialization library";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/oslo-serialization/tox-pass-system-pythonpath.patch b/pkgs/development/python-modules/oslo-serialization/tox-pass-system-pythonpath.patch
new file mode 100644
index 000000000000..3c65faddade0
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-serialization/tox-pass-system-pythonpath.patch
@@ -0,0 +1,11 @@
+diff -ur a/tox.ini b/tox.ini
+--- a/tox.ini	2020-06-16 22:19:25.000000000 +0200
++++ b/tox.ini	2020-09-03 12:56:23.861196969 +0200
+@@ -5,6 +5,7 @@
+ ignore_basepython_conflict = true
+ 
+ [testenv]
++passenv = PYTHONPATH
+ deps =
+   -c{env:UPPER_CONSTRAINTS_FILE:https://releases.openstack.org/constraints/upper/master}
+   -r{toxinidir}/test-requirements.txt
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d44342787b3a..43a19dbb5a46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4144,6 +4144,8 @@ in {
 
   oslo-i18n = disabledIf (pythonOlder "3.6") (callPackage ../development/python-modules/oslo-i18n { });
 
+  oslo-serialization = callPackage ../development/python-modules/oslo-serialization { };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
