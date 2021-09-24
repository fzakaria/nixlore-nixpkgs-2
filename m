From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.apispec-webframeworks: Init at 0.5.2
Date: Fri, 24 Sep 2021 14:10:35 +0000
Message-ID: <139330.patch.c00a37053fe5@nixpkgs.nixlore.dev>
In-Reply-To: <139330@nixpkgs.nixlore.dev>
References: <139330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139330/commits/c00a37053fe5ba5ff01f65bbb97d6b2d7417bf1f
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apispec-webframeworks/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/apispec-webframeworks/default.nix

diff --git a/pkgs/development/python-modules/apispec-webframeworks/default.nix b/pkgs/development/python-modules/apispec-webframeworks/default.nix
new file mode 100644
index 000000000000..7f7bc85105d1
--- /dev/null
+++ b/pkgs/development/python-modules/apispec-webframeworks/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, apispec
+, pytestCheckHook
+, mock
+, flask
+, tornado
+, bottle
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "apispec-webframeworks";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "marshmallow-code";
+    repo = pname;
+    rev = version;
+    sha256 = "0jdyqa78681208k6pxs7j0sbiwjv0bklysyjqgixkxyf2ac6c8q7";
+  };
+
+  propagatedBuildInputs = [
+    apispec
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    mock
+    flask
+    tornado
+    bottle
+  ];
+
+  pythonImportsCheck = [
+    "apispec_webframeworks.flask"
+  ];
+
+  meta = with lib; {
+    description = "Web framework plugins for apispec";
+    homepage = "https://github.com/marshmallow-code/apispec-webframeworks";
+    license = licenses.mit;
+    maintainers = with maintainers; [ glittershark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 972cdf86dc20..88b6431a724b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -525,6 +525,8 @@ in {
 
   apispec = callPackage ../development/python-modules/apispec { };
 
+  apispec-webframeworks = callPackage ../development/python-modules/apispec-webframeworks { };
+
   aplpy = callPackage ../development/python-modules/aplpy { };
 
   appdirs = callPackage ../development/python-modules/appdirs { };
