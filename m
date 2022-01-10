From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.flask-classful: init at 0.15.0-b1
Date: Mon, 10 Jan 2022 23:19:32 +0000
Message-ID: <154351.patch.b2cdef8bb86a@nixpkgs.nixlore.dev>
In-Reply-To: <154351@nixpkgs.nixlore.dev>
References: <154351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154351/commits/b2cdef8bb86a3cd1c4b03a57eb2c90479db2397c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need 0.15 for giftless.
---
 .../version-management/giftless/default.nix   | 58 +++++++++++++++++++
 .../python-modules/flask-classful/default.nix | 43 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 105 insertions(+)
 create mode 100644 pkgs/applications/version-management/giftless/default.nix
 create mode 100644 pkgs/development/python-modules/flask-classful/default.nix

diff --git a/pkgs/applications/version-management/giftless/default.nix b/pkgs/applications/version-management/giftless/default.nix
new file mode 100644
index 000000000000..69baa35cac02
--- /dev/null
+++ b/pkgs/applications/version-management/giftless/default.nix
@@ -0,0 +1,58 @@
+{ python3
+, fetchFromGitHub
+, lib
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "giftless";
+  version = "0.5.0";
+
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "datopian";
+    repo = "giftless";
+    rev = "v${version}";
+    sha256 = "sVVBtTTwhQ8i5x0sGXupul688eBiEz3YLmD8f3+/uqI=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    sphinx
+    recommonmark
+    furo
+  ];
+
+  buildInputs = with python3.pkgs; [
+    figcan
+    flask
+    flask_marshmallow
+    marshmallow-enum
+    pyyaml
+    pyjwt
+    webargs
+    python-dotenv
+    typing-extensions
+    flask-classful
+
+    azure-storage-blob
+    google-cloud-storage
+    boto3
+  ];
+
+  checkInputs = with python3.pkgs; [
+    pytestCheckHook
+    pytest-flake8
+    pytest-isort
+    pytest-mypy
+    pytest-env
+    pytest-cov
+    pytest-vcr
+  ];
+
+  meta = with lib; {
+    description = "Pluggable Git LFS server written";
+    homepage = "https://github.com/datopian/giftless";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/development/python-modules/flask-classful/default.nix b/pkgs/development/python-modules/flask-classful/default.nix
new file mode 100644
index 000000000000..b21e67a167ae
--- /dev/null
+++ b/pkgs/development/python-modules/flask-classful/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flask
+, nose
+, webargs
+}:
+
+buildPythonPackage rec {
+  pname = "Flask-Classful";
+  version = "0.15.0-b1";
+
+  src = fetchFromGitHub {
+    owner = "teracyhq";
+    repo = "flask-classful";
+    rev = "v${version}";
+    sha256 = "+PIfqn//70YDDJZ92VD/QxuTLigI/o2AUQJ0SRLhZxc=";
+  };
+
+  propagatedBuildInputs = [
+    flask
+  ];
+
+  checkInputs = [
+    nose
+    webargs
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    nosetests
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    homepage = "http://flask-classful.teracy.org/";
+    description = "Class based views for Flask";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9dd62e6da43..63bfb86154d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16544,6 +16544,8 @@ with pkgs;
 
   gifticlib = callPackage ../development/libraries/science/biology/gifticlib { };
 
+  giftless = callPackage ../applications/version-management/giftless { };
+
   gio-sharp = callPackage ../development/libraries/gio-sharp { };
 
   givaro = callPackage ../development/libraries/givaro {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c257a60d9ee8..21318f5abfa1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2885,6 +2885,8 @@ in {
 
   flask = callPackage ../development/python-modules/flask { };
 
+  flask-classful = callPackage ../development/python-modules/flask-classful { };
+
   flask-common = callPackage ../development/python-modules/flask-common { };
 
   flask-compress = callPackage ../development/python-modules/flask-compress { };
