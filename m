From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python310Packages.tank-utility: init at 1.4.1
Date: Wed, 24 Aug 2022 20:29:53 +0000
Message-ID: <188219.patch.cf1f301a1e20@nixpkgs.nixlore.dev>
In-Reply-To: <188219@nixpkgs.nixlore.dev>
References: <188219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188219/commits/cf1f301a1e20ddfc37183828c33e893d35ac2d60
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tank-utility/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/tank-utility/default.nix

diff --git a/pkgs/development/python-modules/tank-utility/default.nix b/pkgs/development/python-modules/tank-utility/default.nix
new file mode 100644
index 000000000000..ebcec39f862d
--- /dev/null
+++ b/pkgs/development/python-modules/tank-utility/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mock
+, pytestCheckHook
+, pythonOlder
+, requests
+, responses
+, setuptools
+, urllib3
+}:
+
+buildPythonPackage rec {
+  pname = "tank-utility";
+  version = "1.4.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "krismolendyke";
+    repo = pname;
+    rev = version;
+    hash = "sha256-2cxAaSyreIzQzCUtiolEV7JbGFKL8Mob3337J0jlMsU=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    urllib3
+    setuptools
+  ] ++ urllib3.optional-dependencies.secure;
+
+  checkInputs = [
+    responses
+    mock
+    pytestCheckHook
+  ];
+
+
+  pythonImportsCheck = [
+    "tank_utility"
+  ];
+
+  meta = with lib; {
+    description = "Library for the Tank Utility API";
+    homepage = "https://github.com/krismolendyke/tank-utility";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ce3dca2f6df..48aed1a2094e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10610,6 +10610,8 @@ in {
 
   tailscale = callPackage ../development/python-modules/tailscale { };
 
+  tank-utility = callPackage ../development/python-modules/tank-utility { };
+
   tappy = callPackage ../development/python-modules/tappy { };
 
   tasklib = callPackage ../development/python-modules/tasklib { };
