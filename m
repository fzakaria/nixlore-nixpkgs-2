From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lox: init at 0.11.0
Date: Sun, 01 Jan 2023 17:36:19 +0000
Message-ID: <208653.patch.e67a4e8a77f0@nixpkgs.nixlore.dev>
In-Reply-To: <208653@nixpkgs.nixlore.dev>
References: <208653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208653/commits/e67a4e8a77f03a87564555191f56aa876da3f61b
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lox/default.nix            | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/lox/default.nix

diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
new file mode 100644
index 000000000000..84f6dd380b14
--- /dev/null
+++ b/pkgs/development/python-modules/lox/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, sphinxHook
+, sphinx-rtd-theme
+, pytest-benchmark
+, pytest-mock
+, py
+, pathos
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "lox";
+  version = "0.11.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "BrianPugh";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-kXfFRIFI1OcbDc1LujbFo/Iqg7pgwtXLkIcIFA9nehs=";
+  };
+
+  # patch out pytest-runner and invalid pytest args
+  preBuild = ''
+    sed -i '/pytest-runner/d' ./setup.py
+    sed -i '/collect_ignore/d' ./setup.cfg
+  '';
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    sphinxHook
+    sphinx-rtd-theme
+  ];
+
+  nativeCheckInputs = [
+    py
+    pytestCheckHook
+    pytest-benchmark
+    pytest-mock
+  ];
+
+  propagatedBuildInputs = [
+    pathos
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "lox"
+  ];
+
+  meta = with lib; {
+    description = "Threading and Multiprocessing made easy";
+    homepage = "https://github.com/BrianPugh/lox";
+    changelog = "https://github.com/BrianPugh/lox/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e7f2e055eed..7d0f0d0f063b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5674,6 +5674,8 @@ self: super: with self; {
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
 
+  lox = callPackage ../development/python-modules/lox { };
+
   lrcalc-python = callPackage ../development/python-modules/lrcalc-python { };
 
   lru-dict = callPackage ../development/python-modules/lru-dict { };
