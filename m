From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.unearth: init at 0.6.1
Date: Tue, 26 Jul 2022 14:53:51 +0000
Message-ID: <182981.patch.355a150e8aa3@nixpkgs.nixlore.dev>
In-Reply-To: <182981@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981/commits/355a150e8aa39c40861825fcc55452ac7d92eae1
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unearth/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/unearth/default.nix

diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
new file mode 100644
index 000000000000..c12074136930
--- /dev/null
+++ b/pkgs/development/python-modules/unearth/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+
+, cached-property
+, packaging
+, pdm-pep517
+, requests
+
+, flask
+, pytest-httpserver
+, pytestCheckHook
+, requests-wsgi-adapter
+, trustme
+}:
+
+buildPythonPackage rec {
+  pname = "unearth";
+  version = "0.6.1";
+  format = "pyproject";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S3v719NKEWc9gN+uf6u/khwTmqx4OD+wyhapDTtTpm4=";
+  };
+
+  nativeBuildInputs = [
+    pdm-pep517
+  ];
+
+  propagatedBuildInputs = [
+    packaging
+    requests
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    cached-property
+  ];
+
+  checkInputs = [
+    flask
+    pytest-httpserver
+    pytestCheckHook
+    requests-wsgi-adapter
+    trustme
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/frostming/unearth";
+    description = "A utility to fetch and download python packages";
+    license = licenses.mit;
+    maintainers = with maintainers; [ betaboon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc134cdee47b..a4de5ddffa5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11100,6 +11100,8 @@ in {
 
   uncompyle6 = callPackage ../development/python-modules/uncompyle6 { };
 
+  unearth = callPackage ../development/python-modules/unearth { };
+
   unicodecsv = callPackage ../development/python-modules/unicodecsv { };
 
   unicodedata2 = callPackage ../development/python-modules/unicodedata2 { };
