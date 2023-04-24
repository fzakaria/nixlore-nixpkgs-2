From: "Charles Baynham" <c.baynham@imperial.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.git-version-info: init at 0.6.1
Date: Mon, 24 Apr 2023 20:27:53 +0000
Message-ID: <228014.patch.8b87efa13ca7@nixpkgs.nixlore.dev>
In-Reply-To: <228014@nixpkgs.nixlore.dev>
References: <228014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228014/commits/8b87efa13ca78ab090ff24f142fb28f7dc8c1ca7
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the git-version-info python package
---
 .../git-version-info/default.nix              | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/git-version-info/default.nix

diff --git a/pkgs/development/python-modules/git-version-info/default.nix b/pkgs/development/python-modules/git-version-info/default.nix
new file mode 100644
index 000000000000..b8a866df4d3e
--- /dev/null
+++ b/pkgs/development/python-modules/git-version-info/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, fetchFromGitLab
+, pythonOlder
+, diff-cover
+, pytestCheckHook
+, setuptools
+, setuptools-scm
+, git
+, pytest
+, virtualenv
+}:
+
+buildPythonPackage rec {
+  pname = "git-version-info";
+  version = "0.6.1";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "git_version_info";
+    inherit version;
+    hash = "sha256-5o2MM3Y+0K8aY6KdRme9j3ZKMCuYNl2URvGtpbDjNjg=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    pytest
+  ];
+
+  propagatedBuildInput = [
+    git
+  ];
+
+  nativeCheckInputs = [
+    diff-cover
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "version_info"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest -k "not test_calling_git"
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "A very simple package for getting the git hash of the current repository and
+adding it to a matplotlib plot.";
+    homepage = "https://gitlab.com/charlesbaynham/version_info";
+    license = licenses.mit;
+    maintainers = with maintainers; [ charlesbaynham ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6af5c709edb..5c4477d4f0d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3969,6 +3969,8 @@ self: super: with self; {
 
   gitpython = callPackage ../development/python-modules/gitpython { };
 
+  git-version-info = callPackage ../development/python-modules/git-version-info { };
+
   glad =  callPackage ../development/python-modules/glad { };
 
   glad2 =  callPackage ../development/python-modules/glad2 { };
