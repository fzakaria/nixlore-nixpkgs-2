From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.neo4j: fix name
Date: Thu, 09 Jun 2022 09:17:18 +0000
Message-ID: <177007.patch.eba9d69732a2@nixpkgs.nixlore.dev>
In-Reply-To: <177007@nixpkgs.nixlore.dev>
References: <177007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177007/commits/eba9d69732a22430e0717096889d23c46a56373b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neo4j-driver/default.nix   | 39 -------------------
 .../python-modules/neo4j/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 40 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/neo4j-driver/default.nix
 create mode 100644 pkgs/development/python-modules/neo4j/default.nix

diff --git a/pkgs/development/python-modules/neo4j-driver/default.nix b/pkgs/development/python-modules/neo4j-driver/default.nix
deleted file mode 100644
index fc5b98dd448e..000000000000
--- a/pkgs/development/python-modules/neo4j-driver/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, pytz
-}:
-
-buildPythonPackage rec {
-  pname = "neo4j-driver";
-  version = "4.4.4";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "neo4j";
-    repo = "neo4j-python-driver";
-    rev = version;
-    sha256 = "sha256-Sd+ZeyJCzqGsBl3rdxfKPD0gYZ49qAfiRbuXaNGpj8M=";
-  };
-
-  propagatedBuildInputs = [
-    pytz
-  ];
-
-  # Missing dependencies
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "neo4j"
-  ];
-
-  meta = with lib; {
-    description = "Neo4j Bolt Driver for Python";
-    homepage = "https://github.com/neo4j/neo4j-python-driver";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
new file mode 100644
index 000000000000..8a0d1ce39439
--- /dev/null
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "neo4j";
+  version = "4.4.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "neo4j";
+    repo = "neo4j-python-driver";
+    rev = version;
+    hash = "sha256-Sd+ZeyJCzqGsBl3rdxfKPD0gYZ49qAfiRbuXaNGpj8M=";
+  };
+
+  propagatedBuildInputs = [
+    pytz
+  ];
+
+  # Missing dependencies
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "neo4j"
+  ];
+
+  meta = with lib; {
+    description = "Neo4j Bolt Driver for Python";
+    homepage = "https://github.com/neo4j/neo4j-python-driver";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c746cc814da..7cb4910213d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5729,7 +5729,7 @@ in {
 
   neo = callPackage ../development/python-modules/neo { };
 
-  neo4j-driver = callPackage ../development/python-modules/neo4j-driver { };
+  neo4j = callPackage ../development/python-modules/neo4j { };
 
   nessclient = callPackage ../development/python-modules/nessclient { };
 
