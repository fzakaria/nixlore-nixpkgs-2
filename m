From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-mailman: init at 0.3.0
Date: Thu, 22 Sep 2022 16:54:59 +0000
Message-ID: <192456.patch.283707a3ef94@nixpkgs.nixlore.dev>
In-Reply-To: <192456@nixpkgs.nixlore.dev>
References: <192456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192456/commits/283707a3ef9423f31789dea9ea4e744f1191b850
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/flask-mailman/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-mailman/default.nix

diff --git a/pkgs/development/python-modules/flask-mailman/default.nix b/pkgs/development/python-modules/flask-mailman/default.nix
new file mode 100644
index 000000000000..aa8ffae24370
--- /dev/null
+++ b/pkgs/development/python-modules/flask-mailman/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, mkdocs-material-extensions
+, flask
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "flask-mailman";
+  version = "0.3.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "waynerv";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-cfLtif+48M6fqOkBbi4PJRFpf9FRXCPesktFQky34eU=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    flask
+    mkdocs-material-extensions
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "flask_mailman" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/waynerv/flask-mailman";
+    description = "Flask extension providing simple email sending capabilities.";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ gador ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c25db1beea00..8f93db3af9e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3360,6 +3360,8 @@ in {
 
   flask_mail = callPackage ../development/python-modules/flask-mail { };
 
+  flask-mailman = callPackage ../development/python-modules/flask-mailman { };
+
   flask_marshmallow = callPackage ../development/python-modules/flask-marshmallow { };
 
   flask_migrate = callPackage ../development/python-modules/flask-migrate { };
