From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.aiofile: init at 3.8.0
Date: Thu, 22 Sep 2022 23:21:46 +0000
Message-ID: <192505.patch.ab89aac13ed6@nixpkgs.nixlore.dev>
In-Reply-To: <192505@nixpkgs.nixlore.dev>
References: <192505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192505/commits/ab89aac13ed6b4814b166107da25426449f559d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiofile/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiofile/default.nix

diff --git a/pkgs/development/python-modules/aiofile/default.nix b/pkgs/development/python-modules/aiofile/default.nix
new file mode 100644
index 000000000000..ec09473e2072
--- /dev/null
+++ b/pkgs/development/python-modules/aiofile/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, aiomisc
+, asynctest
+, caio
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "aiofile";
+  version = "3.8.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "mosquito";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-PIImQZ1ymazsOg8qmlO91tNYHwXqK/d8AuKPsWYvh0w=";
+  };
+
+  propagatedBuildInputs = [
+    caio
+  ];
+
+  checkInputs = [
+    aiomisc
+    asynctest
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "aiofile"
+  ];
+
+  meta = with lib; {
+    description = "File operations with asyncio support";
+    homepage = "https://github.com/mosquito/aiofile";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79538788d8fc..2ab09113109b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -306,6 +306,8 @@ in {
 
   aioextensions = callPackage ../development/python-modules/aioextensions { };
 
+  aiofile = callPackage ../development/python-modules/aiofile { };
+
   aiofiles = callPackage ../development/python-modules/aiofiles { };
 
   aioflo = callPackage ../development/python-modules/aioflo { };
