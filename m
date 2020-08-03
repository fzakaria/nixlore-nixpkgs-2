From: "Roger Qiu" <roger@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flask-restx: init at 0.2.0
Date: Mon, 03 Aug 2020 06:38:27 +0000
Message-ID: <94590.patch.24058b5d0830@nixpkgs.nixlore.dev>
In-Reply-To: <94590@nixpkgs.nixlore.dev>
References: <94590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94590/commits/24058b5d0830e82d51649698511bf7c3399521f4
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-restx/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-restx/default.nix

diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
new file mode 100644
index 000000000000..caf679a5635c
--- /dev/null
+++ b/pkgs/development/python-modules/flask-restx/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchPypi
+, jsonschema
+, flask
+, six
+, aniso8601
+, pytz
+, isPy27
+, enum34
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "flask-restx";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "19gjlb27x1wn77gmkma0p6j7jf6dwr20nx55a1dfrx1khf0a31ya";
+  };
+
+  propagatedBuildInputs = [
+    aniso8601
+    jsonschema
+    flask
+    six
+    pytz
+  ] ++ lib.optional isPy27 enum34;
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/python-restx/flask-restx";
+    description = "Flask-RESTX is an extension for Flask that adds support for quickly building REST APIs";
+    license = lib.licenses.bsd3;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa0a2d6d8ff1..b6e99ca6db1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3943,6 +3943,8 @@ in {
 
   flask-restplus = callPackage ../development/python-modules/flask-restplus { };
 
+  flask-restx = callPackage ../development/python-modules/flask-restx { };
+
   flask-reverse-proxy-fix = callPackage ../development/python-modules/flask-reverse-proxy-fix { };
 
   flask_script = callPackage ../development/python-modules/flask-script { };
