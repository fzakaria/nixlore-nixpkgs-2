From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrmvtransport: rename from PyRMVtransport
Date: Sat, 06 Nov 2021 21:41:48 +0000
Message-ID: <144932.patch.abf50beb0280@nixpkgs.nixlore.dev>
In-Reply-To: <144932@nixpkgs.nixlore.dev>
References: <144932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144932/commits/abf50beb0280fe159ad91bac5376056442e62324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/PyRMVtransport/default.nix | 51 ------------------
 .../python-modules/pyrmvtransport/default.nix | 54 +++++++++++++++++++
 .../home-assistant/component-packages.nix     |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 56 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/PyRMVtransport/default.nix
 create mode 100644 pkgs/development/python-modules/pyrmvtransport/default.nix

diff --git a/pkgs/development/python-modules/PyRMVtransport/default.nix b/pkgs/development/python-modules/PyRMVtransport/default.nix
deleted file mode 100644
index aee4789f93bf..000000000000
--- a/pkgs/development/python-modules/PyRMVtransport/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, flit
-, async-timeout
-, lxml
-, httpx
-, pytestCheckHook
-, pytest-asyncio
-, pytest-httpx
-}:
-
-buildPythonPackage rec {
-  pname = "PyRMVtransport";
-  version = "0.3.2";
-  format = "pyproject";
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "cgtobi";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0m74m3dhxmbv10hsvs7cpshzs3pg66va5lyq94i5j1nxrl9i7spb";
-  };
-
-  nativeBuildInputs = [
-    flit
-  ];
-
-  propagatedBuildInputs = [
-    async-timeout
-    httpx
-    lxml
-  ];
-
-  pythonImportsCheck = [ "RMVtransport" ];
-
-  checkInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    pytest-httpx
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/cgtobi/PyRMVtransport";
-    description = "Get transport information from opendata.rmv.de";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyrmvtransport/default.nix b/pkgs/development/python-modules/pyrmvtransport/default.nix
new file mode 100644
index 000000000000..b8104ef23707
--- /dev/null
+++ b/pkgs/development/python-modules/pyrmvtransport/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, flit
+, async-timeout
+, lxml
+, httpx
+, pytestCheckHook
+, pytest-asyncio
+, pytest-httpx
+}:
+
+buildPythonPackage rec {
+  pname = "pyrmvtransport";
+  version = "0.3.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "cgtobi";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0m74m3dhxmbv10hsvs7cpshzs3pg66va5lyq94i5j1nxrl9i7spb";
+  };
+
+  nativeBuildInputs = [
+    flit
+  ];
+
+  propagatedBuildInputs = [
+    async-timeout
+    httpx
+    lxml
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-httpx
+  ];
+
+  pythonImportsCheck = [
+    "RMVtransport"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cgtobi/PyRMVtransport";
+    description = "Get transport information from opendata.rmv.de";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index c41791a90540..8eb8ff5c2b2a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -713,7 +713,7 @@
     "ripple" = ps: with ps; [ ]; # missing inputs: python-ripple-api
     "risco" = ps: with ps; [ pyrisco ];
     "rituals_perfume_genie" = ps: with ps; [ pyrituals ];
-    "rmvtransport" = ps: with ps; [ PyRMVtransport ];
+    "rmvtransport" = ps: with ps; [ pyrmvtransport ];
     "rocketchat" = ps: with ps; [ ]; # missing inputs: rocketchat-API
     "roku" = ps: with ps; [ rokuecp ];
     "roomba" = ps: with ps; [ roombapy ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 595967fa63b3..0498ca05a4b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6952,7 +6952,7 @@ in {
 
   pyRFC3339 = callPackage ../development/python-modules/pyrfc3339 { };
 
-  PyRMVtransport = callPackage ../development/python-modules/PyRMVtransport { };
+  pyrmvtransport = callPackage ../development/python-modules/pyrmvtransport { };
 
   Pyro4 = callPackage ../development/python-modules/pyro4 { };
 
