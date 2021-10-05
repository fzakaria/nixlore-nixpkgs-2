From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.mypy-zope: init 0.3.2
Date: Tue, 05 Oct 2021 15:22:38 +0000
Message-ID: <140627.patch.ca285f0e0f34@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627/commits/ca285f0e0f34874c8fe53f23ba1f597cd1039f7a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mypy-zope/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mypy-zope/default.nix

diff --git a/pkgs/development/python-modules/mypy-zope/default.nix b/pkgs/development/python-modules/mypy-zope/default.nix
new file mode 100644
index 000000000000..40d258a85be5
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-zope/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, mypy
+, toml
+, zope_interface
+, zope_schema
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-zope";
+  version = "0.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8eea53a0ecce8bce433527d1cccb4e2e32da07b730f4730c6a503ebddf297520";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg --replace "mypy==0.910" "mypy"
+  '';
+
+  propagatedBuildInputs = [
+    zope_interface
+    zope_schema
+    mypy
+    toml
+  ];
+
+  pythonImportsCheck = [ "mypy_zope" ];
+
+  meta = with lib; {
+    description = "Plugin for mypy to support zope interfaces";
+    homepage = "https://github.com/Shoobx/mypy-zope";
+    license = licenses.mit;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f447d82ffdb1..7a9afb4d2b81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4950,6 +4950,8 @@ in {
 
   mypy-protobuf = callPackage ../development/python-modules/mypy-protobuf { };
 
+  mypy-zope = callPackage ../development/python-modules/mypy-zope { };
+
   mysqlclient = callPackage ../development/python-modules/mysqlclient { };
 
   mysql-connector = callPackage ../development/python-modules/mysql-connector { };
