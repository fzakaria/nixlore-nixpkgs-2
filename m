From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.flask-basicauth: init at 0.2.0
Date: Thu, 18 Jun 2020 11:41:29 +0000
Message-ID: <90762.patch.6e19aa1d0e16@nixpkgs.nixlore.dev>
In-Reply-To: <90762@nixpkgs.nixlore.dev>
References: <90762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90762/commits/6e19aa1d0e166c549881e2ddd8718b9ed44fa394
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required depencendy before updating the locustio package.
---
 .../flask-basicauth/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-basicauth/default.nix

diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
new file mode 100644
index 000000000000..42b4b7352385
--- /dev/null
+++ b/pkgs/development/python-modules/flask-basicauth/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, flask }:
+
+buildPythonPackage rec {
+  pname = "Flask-BasicAuth";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-3169SJ3AkUwiRBnaBZ2ZHrcpiKAc3UuVbVKTLOfVAf8=";
+  };
+
+  propagatedBuildInputs = [ flask ];
+
+  # fails because use a deprecated flask style
+  doCheck = false;
+
+  meta = with lib; {
+    description = "HTTP basic access authentication for Flask.";
+    homepage = "https://github.com/jpvanhal/flask-basicauth://github.com/miguelgrinberg/Flask-HTTPAuth";
+    license = licenses.mit;
+    maintainers = with maintainers; [ teto ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5bc5a54f7a6..1ee038e3ee64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3749,6 +3749,8 @@ in {
 
   flask-babelex = callPackage ../development/python-modules/flask-babelex { };
 
+  flask-basicauth = callPackage ../development/python-modules/flask-basicauth { };
+
   flask-bcrypt = callPackage ../development/python-modules/flask-bcrypt { };
 
   flask-bootstrap = callPackage ../development/python-modules/flask-bootstrap { };
