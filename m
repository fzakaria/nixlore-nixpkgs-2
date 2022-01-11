From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python2Packages.pytest-forked: init at 1.3.0
Date: Tue, 11 Jan 2022 21:07:59 +0000
Message-ID: <154653.patch.baf2fc714707@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653/commits/baf2fc71470742043f29aa0f6f96aa32b597ba1d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-forked/1.3.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-forked/1.3.nix

diff --git a/pkgs/development/python-modules/pytest-forked/1.3.nix b/pkgs/development/python-modules/pytest-forked/1.3.nix
new file mode 100644
index 000000000000..cbba86641c13
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-forked/1.3.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, py
+, pytest
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-forked";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6aa9ac7e00ad1a539c41bec6d21011332de671e938c7637378ec9710204e37ca";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    py
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Run tests in isolated forked subprocesses";
+    homepage = "https://github.com/pytest-dev/pytest-forked";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 01f77c482d1b..14fa15033e30 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -118,6 +118,8 @@ with self; with super; {
 
   pytest = pytest_4;
 
+  pytest-forked = callPackage ../development/python-modules/pytest-forked/1.3.nix { };
+
   pytest-runner = callPackage ../development/python-modules/pytest-runner/2.nix { };
 
   pytest-xdist = callPackage ../development/python-modules/pytest-xdist/1.nix { };
