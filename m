From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.pipenv: init at 2022.7.24
Date: Wed, 27 Jul 2022 09:50:00 +0000
Message-ID: <183086.patch.1b3606d0d603@nixpkgs.nixlore.dev>
In-Reply-To: <183086@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086/commits/1b3606d0d603ec8d463a063e1727ddd531a8d75a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pipenv/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pipenv/default.nix

diff --git a/pkgs/development/python-modules/pipenv/default.nix b/pkgs/development/python-modules/pipenv/default.nix
new file mode 100644
index 000000000000..9587a4492be0
--- /dev/null
+++ b/pkgs/development/python-modules/pipenv/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, virtualenv-clone
+, certifi
+, pytestCheckHook
+, requests
+, pytest-pypi
+}:
+
+buildPythonPackage rec {
+  pname = "pipenv";
+  version = "2022.7.24";
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-vxJ6AcBGM2+s97h8fbYHuQ4EesdZdDcrKgGljIuUG2A=";
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    virtualenv-clone
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-pypi
+    requests
+  ];
+
+  pythonImportsCheck = [ "pipenv" ];
+
+  meta = with lib; {
+    description = "Python Development Workflow for Humans";
+    homepage = "https://github.com/pypa/pipenv";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10ee4cadea0b..3749a2955ec3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6588,6 +6588,8 @@ in {
 
   pipdeptree = callPackage ../development/python-modules/pipdeptree { };
 
+  pipenv = callPackage ../development/python-modules/pipenv { };
+
   pipenv-poetry-migrate = callPackage ../development/python-modules/pipenv-poetry-migrate { };
 
   pip-api = callPackage ../development/python-modules/pip-api { };
