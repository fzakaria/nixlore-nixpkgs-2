From: "Erik Rodriguez" <erik@rodgz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidalapi: init at 0.7.0
Date: Wed, 11 Jan 2023 16:04:26 +0000
Message-ID: <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
In-Reply-To: <210219@nixpkgs.nixlore.dev>
References: <210219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210219/commits/9f5fc1ba37ae05bbe47ae6c1f5d9ed2f03f40306
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checkPhase is disabled because all tests try to connect to the internet, which is forbidden in the sandbox.
---
 .../python-modules/tidalapi/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/tidalapi/default.nix

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
new file mode 100644
index 000000000000..405b7cea1198
--- /dev/null
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, python-dateutil
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "tidalapi";
+  version = "0.7.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-LdlTBkCOb7tXiupsNJ5lbk38syKXeADvi2IdGpW/dk8=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    python-dateutil
+  ];
+
+  doCheck = false; # tests require internet access
+
+  pythonImportsCheck = [
+    "tidalapi"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/tamland/python-tidal/releases/tag/v${version}";
+    description = "Unofficial Python API for TIDAL music streaming service";
+    homepage = "https://github.com/tamland/python-tidal";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.rodrgz ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4deea32d2aa9..ea5d25ebac72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11263,6 +11263,8 @@ self: super: with self; {
     py = python.override { x11Support=true; };
   };
 
+  tidalapi = callPackage ../development/python-modules/tidalapi { };
+
   tidyexc = callPackage ../development/python-modules/tidyexc { };
 
   tidylib = callPackage ../development/python-modules/pytidylib { };
