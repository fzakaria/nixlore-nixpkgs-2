From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python2Packages.pytest-timeout: init at 1.4.2
Date: Tue, 11 Jan 2022 21:08:03 +0000
Message-ID: <154653.patch.8820524678dc@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653/commits/8820524678dcd79e9cd02e8af24b3ddef131d20b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-timeout/1.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-timeout/1.nix

diff --git a/pkgs/development/python-modules/pytest-timeout/1.nix b/pkgs/development/python-modules/pytest-timeout/1.nix
new file mode 100644
index 000000000000..40f67eb0b0ba
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-timeout/1.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pytestCheckHook
+, pexpect
+, pytest-cov
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-timeout";
+  version = "1.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xnsigs0kmpq1za0d4i522sp3f71x5bgpdh3ski0rs74yqy13cr0";
+  };
+
+  buildInputs = [ pytest ];
+
+  checkInputs = [ pytestCheckHook pexpect pytest-cov ];
+
+  disabledTests = [
+    "test_suppresses_timeout_when_pdb_is_entered"
+    # Remove until https://github.com/pytest-dev/pytest/pull/7207 or similar
+    "test_suppresses_timeout_when_debugger_is_entered"
+  ];
+  pytestFlagsArray = [
+    "-ra"
+  ];
+
+  meta = with lib; {
+    description = "py.test plugin to abort hanging tests";
+    homepage = "https://github.com/pytest-dev/pytest-timeout/";
+    changelog = "https://github.com/pytest-dev/pytest-timeout/#changelog";
+    license = licenses.mit;
+    maintainers = with maintainers; [ makefu costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 0b515b63a3df..4ff940323f38 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -124,6 +124,8 @@ with self; with super; {
 
   pytest-runner = callPackage ../development/python-modules/pytest-runner/2.nix { };
 
+  pytest-timeout = callPackage ../development/python-modules/pytest-timeout/1.nix { };
+
   pytest-xdist = callPackage ../development/python-modules/pytest-xdist/1.nix { };
 
   pyyaml = callPackage ../development/python-modules/pyyaml/5.nix { };
