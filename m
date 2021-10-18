From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.airthings-cloud: rename module
Date: Mon, 18 Oct 2021 07:35:03 +0000
Message-ID: <142057.patch.75eebdced1e5@nixpkgs.nixlore.dev>
In-Reply-To: <142057@nixpkgs.nixlore.dev>
References: <142057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142057/commits/75eebdced1e5c51eef172085709a514b0d0960d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../airthings-cloud/default.nix               | 39 +++++++++++++++++++
 .../python-modules/airthings/default.nix      | 39 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 40 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/python-modules/airthings-cloud/default.nix
 delete mode 100644 pkgs/development/python-modules/airthings/default.nix

diff --git a/pkgs/development/python-modules/airthings-cloud/default.nix b/pkgs/development/python-modules/airthings-cloud/default.nix
new file mode 100644
index 000000000000..ca80f38c899d
--- /dev/null
+++ b/pkgs/development/python-modules/airthings-cloud/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, aiohttp
+, async-timeout
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "airthings-cloud";
+  version = "0.0.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "Danielhiversen";
+    repo = "pyAirthings";
+    rev = version;
+    sha256 = "08cbysx5p9k8hzr6sdykx91j0gx8x15b8807338dsl3qx8nhfb8j";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    async-timeout
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "airthings" ];
+
+  meta = with lib; {
+    description = "Python module for Airthings";
+    homepage = "https://github.com/Danielhiversen/pyAirthings";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/airthings/default.nix b/pkgs/development/python-modules/airthings/default.nix
deleted file mode 100644
index 21525941cb26..000000000000
--- a/pkgs/development/python-modules/airthings/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, aiohttp
-, async-timeout
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "airthings";
-  version = "0.0.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "Danielhiversen";
-    repo = "pyAirthings";
-    rev = version;
-    sha256 = "08cbysx5p9k8hzr6sdykx91j0gx8x15b8807338dsl3qx8nhfb8j";
-  };
-
-  propagatedBuildInputs = [
-    aiohttp
-    async-timeout
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "airthings" ];
-
-  meta = with lib; {
-    description = "Python module for Airthings";
-    homepage = "https://github.com/Danielhiversen/pyAirthings";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 573d73ba7cf6..154c071b0dc3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -403,7 +403,7 @@ in {
 
   airly = callPackage ../development/python-modules/airly { };
 
-  airthings = callPackage ../development/python-modules/airthings { };
+  airthings-cloud = callPackage ../development/python-modules/airthings-cloud { };
 
   ajpy = callPackage ../development/python-modules/ajpy { };
 
