From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pybars3: init at 0.9.7
Date: Fri, 20 Jan 2023 21:39:01 +0000
Message-ID: <211829.patch.18bc6c1176d3@nixpkgs.nixlore.dev>
In-Reply-To: <211829@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829/commits/18bc6c1176d33389cbdcbd61beaeed108f3d83fd
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybars3/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybars3/default.nix

diff --git a/pkgs/development/python-modules/pybars3/default.nix b/pkgs/development/python-modules/pybars3/default.nix
new file mode 100644
index 000000000000..f7eecd6843ac
--- /dev/null
+++ b/pkgs/development/python-modules/pybars3/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, unittestCheckHook
+, pymeta3
+}:
+
+buildPythonPackage rec {
+  pname = "pybars3";
+  version = "0.9.7";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ashH6QXlO5xbk2rxEskQR14nv3Z/efRSjBb5rx7A4lI=";
+  };
+
+  propagatedBuildInputs = [ pymeta3 ];
+
+  checkInputs = [ unittestCheckHook ];
+
+  preCheck = ''
+    rm tests.py
+  '';
+
+  pythonImportsCheck = [
+    "pybars"
+  ];
+
+  meta = with lib; {
+    description = "Handlebars.js for Python 3 and 2";
+    homepage = "https://github.com/wbond/pybars3";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae0255988122..9f1ac53d0279 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7947,6 +7947,8 @@ self: super: with self; {
 
   pybalboa = callPackage ../development/python-modules/pybalboa { };
 
+  pybars3 = callPackage ../development/python-modules/pybars3 { };
+
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
   pybids = callPackage ../development/python-modules/pybids { };
