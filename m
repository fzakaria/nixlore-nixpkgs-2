From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python2Packages.flake8: reinit at 3.9.2
Date: Mon, 22 Nov 2021 22:03:54 +0000
Message-ID: <147055.patch.5648a0241d53@nixpkgs.nixlore.dev>
In-Reply-To: <147055@nixpkgs.nixlore.dev>
References: <147055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147055/commits/5648a0241d532a918ccea163a797a57ccd64dd36
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8/3.nix | 60 ++++++++++++++++++++
 pkgs/top-level/python2-packages.nix          |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8/3.nix

diff --git a/pkgs/development/python-modules/flake8/3.nix b/pkgs/development/python-modules/flake8/3.nix
new file mode 100644
index 000000000000..e27be602d7a7
--- /dev/null
+++ b/pkgs/development/python-modules/flake8/3.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, configparser
+, enum34
+, mccabe
+, pycodestyle
+, pyflakes
+, functools32
+, typing
+, importlib-metadata
+, mock
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "flake8";
+  version = "3.9.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07528381786f2a6237b061f6e96610a4167b226cb926e2aa2b6b1d78057c576b";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "pyflakes >= 2.3.0, < 2.4.0" "pyflakes >= 2.3.0, < 2.5.0"
+  '';
+
+  propagatedBuildInputs = [
+    pyflakes
+    pycodestyle
+    mccabe
+  ] ++ lib.optionals (pythonOlder "3.2") [
+    configparser
+    functools32
+  ] ++ lib.optionals (pythonOlder "3.4") [
+    enum34
+  ] ++ lib.optionals (pythonOlder "3.5") [
+    typing
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
+
+  # Tests fail on Python 3.7 due to importlib using a deprecated interface
+  doCheck = !(pythonOlder "3.8");
+
+  checkInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Flake8 is a wrapper around pyflakes, pycodestyle and mccabe.";
+    homepage = "https://github.com/pycqa/flake8";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index f9f9dc3bdb66..125780970ee9 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -112,6 +112,8 @@ with self; with super; {
 
   filelock =  callPackage ../development/python-modules/filelock/3.2.nix { };
 
+  flake8 = callPackage ../development/python-modules/flake8/3.nix { };
+
   flask = callPackage ../development/python-modules/flask/1.nix { };
 
   flask_ldap_login = callPackage ../development/python-modules/flask-ldap-login { };
