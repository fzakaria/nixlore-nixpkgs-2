From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python2Packages.pytest-forked: init at 1.3.0
Date: Tue, 01 Feb 2022 18:36:06 +0000
Message-ID: <157733.patch.587c5c84213b@nixpkgs.nixlore.dev>
In-Reply-To: <157733@nixpkgs.nixlore.dev>
References: <157733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157733/commits/587c5c84213ba557c1be5a05d4d63f85a0d0b5c5
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/pytest-forked/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python2-modules/pytest-forked/default.nix

diff --git a/pkgs/development/python2-modules/pytest-forked/default.nix b/pkgs/development/python2-modules/pytest-forked/default.nix
new file mode 100644
index 000000000000..cbba86641c13
--- /dev/null
+++ b/pkgs/development/python2-modules/pytest-forked/default.nix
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
index 1fac4ac2a9a0..662337995156 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -130,6 +130,8 @@ with self; with super; {
       };
     };
 
+  pytest-forked = callPackage ../development/python2-modules/pytest-forked { };
+
   pytest-runner = callPackage ../development/python2-modules/pytest-runner { };
 
   pytest-xdist = callPackage ../development/python2-modules/pytest-xdist { };
