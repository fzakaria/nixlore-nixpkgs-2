From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python310Packages.psrpcore: init at 0.1.2
Date: Thu, 09 Jun 2022 09:17:15 +0000
Message-ID: <177007.patch.aa7ef89f480f@nixpkgs.nixlore.dev>
In-Reply-To: <177007@nixpkgs.nixlore.dev>
References: <177007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177007/commits/aa7ef89f480f55e369b1b817ab4238d2888bd74b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psrpcore/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++-
 2 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/psrpcore/default.nix

diff --git a/pkgs/development/python-modules/psrpcore/default.nix b/pkgs/development/python-modules/psrpcore/default.nix
new file mode 100644
index 000000000000..41c514d2ca63
--- /dev/null
+++ b/pkgs/development/python-modules/psrpcore/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, cryptography
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+, xmldiff
+}:
+
+buildPythonPackage rec {
+  pname = "psrpcore";
+  version = "0.1.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "jborean93";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-f1NGE+wSgi8yqBicZZRfUqzinsqazuIaoAje2y+dK1w=";
+  };
+
+  propagatedBuildInputs = [
+    cryptography
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    xmldiff
+  ];
+
+
+  pythonImportsCheck = [
+    "psrpcore"
+  ];
+
+  meta = with lib; {
+    description = "Library for the PowerShell Remoting Protocol (PSRP)";
+    homepage = "https://github.com/jborean93/psrpcore";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e553cf8addf..b8733f1d673d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6445,11 +6445,13 @@ in {
 
   pencompy = callPackage ../development/python-modules/pencompy { };
 
+  phonopy = callPackage ../development/python-modules/phonopy { };
+
   pixcat = callPackage ../development/python-modules/pixcat { };
 
-  pyprecice = callPackage ../development/python-modules/pyprecice { };
+  psrpcore = callPackage ../development/python-modules/psrpcore { };
 
-  phonopy = callPackage ../development/python-modules/phonopy { };
+  pyprecice = callPackage ../development/python-modules/pyprecice { };
 
   phpserialize = callPackage ../development/python-modules/phpserialize { };
 
