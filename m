From: "Charles Baynham" <charles.baynham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipdeptree: init at 2.2.1
Date: Sun, 13 Mar 2022 15:55:15 +0000
Message-ID: <164013.patch.e1275103bc23@nixpkgs.nixlore.dev>
In-Reply-To: <164013@nixpkgs.nixlore.dev>
References: <164013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164013/commits/e1275103bc23c8d6877ce54a14f40d40f5a752d4
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package pipdeptree
---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/pipdeptree/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pipdeptree/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99b64520ffa7..69e53fc66d08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2025,6 +2025,12 @@
     githubId = 8228888;
     name = "Charlie Hanley";
   };
+  charlesbaynham = {
+    email = "charlesbaynham@gmail.com";
+    github = "charlesbaynham";
+    githubId = 4397637;
+    name = "Charles Baynham";
+  };
   CharlesHD = {
     email = "charleshdespointes@gmail.com";
     github = "CharlesHD";
diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
new file mode 100644
index 000000000000..b6dbfe53d8d9
--- /dev/null
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, tox
+, pip
+}:
+
+buildPythonPackage rec {
+  pname = "pipdeptree";
+  version = "2.2.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.4";
+
+  src = fetchFromGitHub {
+    owner = "naiquevin";
+    repo = "pipdeptree";
+    rev = "${version}";
+    sha256 = "sha256-CL0li/79qptOtOGLwder5s0+6zv7+PUnl+bD6p+XBtA=";
+  };
+
+  propagatedBuildInputs = [
+    pip
+  ];
+
+  checkInputs = [
+    tox
+  ];
+
+  pythonImportsCheck = [
+    "pipdeptree"
+  ];
+
+  meta = with lib; {
+    description = "Command line utility to show dependency tree of packages";
+    homepage = "https://github.com/naiquevin/pipdeptree";
+    license = licenses.mit;
+    maintainers = with maintainers; [ charlesbaynham ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25bab7f31af6..6ca4c75b9269 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6160,6 +6160,8 @@ in {
 
   pipdate = callPackage ../development/python-modules/pipdate { };
 
+  pipdeptree = callPackage ../development/python-modules/pipdeptree { };
+
   pipenv-poetry-migrate = callPackage ../development/python-modules/pipenv-poetry-migrate { };
 
   pip-tools = callPackage ../development/python-modules/pip-tools { };
