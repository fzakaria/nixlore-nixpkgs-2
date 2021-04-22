From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connectedcars: init at 0.1.5
Date: Thu, 22 Apr 2021 18:56:18 +0000
Message-ID: <120252.patch.e394e2400f2e@nixpkgs.nixlore.dev>
In-Reply-To: <120252@nixpkgs.nixlore.dev>
References: <120252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120252/commits/e394e2400f2e8d7fd08a910207adbf090496b6f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/connectedcars/default.nix  | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/connectedcars/default.nix

diff --git a/pkgs/development/python-modules/connectedcars/default.nix b/pkgs/development/python-modules/connectedcars/default.nix
new file mode 100644
index 000000000000..ec4399465082
--- /dev/null
+++ b/pkgs/development/python-modules/connectedcars/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, aiohttp
+, attrs
+, python-dateutil
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "connectedcars";
+  version = "0.1.5";
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "niklascp";
+    repo = "connectedcars-python";
+    rev = "v${version}";
+    sha256 = "062fzhg9qd7gzkzanzi2nq27kx7599abcjssxcx8caqzididz0h6";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    attrs
+    python-dateutil
+  ];
+
+  # Project has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "connectedcars" ];
+
+  meta = with lib; {
+    description = "Python package for the ConnectedCars REST API";
+    homepage = "https://github.com/niklascp/connectedcars-python";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22df1c35d93..9abb425a0904 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1294,6 +1294,8 @@ in {
 
   connect-box = callPackage ../development/python-modules/connect_box { };
 
+  connectedcars = callPackage ../development/python-modules/connectedcars { };
+
   cerberus = callPackage ../development/python-modules/cerberus { };
 
   cert-chain-resolver = callPackage ../development/python-modules/cert-chain-resolver { };
