From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.radon: init at 5.1.0
Date: Wed, 17 Aug 2022 18:33:53 +0000
Message-ID: <187154.patch.ee93d293ec4a@nixpkgs.nixlore.dev>
In-Reply-To: <187154@nixpkgs.nixlore.dev>
References: <187154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187154/commits/ee93d293ec4a538e8dd2ec2869cd94fa83e4e838
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/radon/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/radon/default.nix

diff --git a/pkgs/development/python-modules/radon/default.nix b/pkgs/development/python-modules/radon/default.nix
new file mode 100644
index 000000000000..2948dbd00bcf
--- /dev/null
+++ b/pkgs/development/python-modules/radon/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, mando
+, colorama
+, future
+, pytest-mock
+}:
+
+buildPythonPackage rec {
+  pname = "radon";
+  version = "5.1.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rubik";
+    repo = "radon";
+    rev = "v${version}";
+    sha256 = "sha256-5gO3Wciqecv6uXC8cwDk/DQIM7fQ9muw/u+z73fV6aY=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  propagatedBuildInputs = [
+    mando
+    colorama
+    future
+  ];
+
+  pythonImportsCheck = [
+    "radon"
+  ];
+
+  meta = with lib; {
+    description = "Code Metrics in Python";
+    homepage = "https://radon.readthedocs.org/";
+    changelog = "https://github.com/rubik/radon/blob/master/CHANGELOG";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0871b3fc05f9..2918e1cd63e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9754,6 +9754,8 @@ self: super: with self; {
 
   radish-bdd = callPackage ../development/python-modules/radish-bdd { };
 
+  radon = callPackage ../development/python-modules/radon { };
+
   railroad-diagrams = callPackage ../development/python-modules/railroad-diagrams { };
 
   rainbowstream = callPackage ../development/python-modules/rainbowstream { };
