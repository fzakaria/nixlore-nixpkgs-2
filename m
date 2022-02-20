From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataclass-csv: init at 1.4.0
Date: Sun, 20 Feb 2022 02:38:37 +0000
Message-ID: <160996.patch.fc1c6b81a96f@nixpkgs.nixlore.dev>
In-Reply-To: <160996@nixpkgs.nixlore.dev>
References: <160996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160996/commits/fc1c6b81a96f337067413f8f403439ef07b86085
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataclass-csv/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/dataclass-csv/default.nix

diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
new file mode 100644
index 000000000000..b5654bfd58a6
--- /dev/null
+++ b/pkgs/development/python-modules/dataclass-csv/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pytest-runner
+}:
+
+buildPythonPackage rec {
+  pname = "dataclass-csv";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "dfurtado";
+    repo = pname;
+    rev = version;
+    sha256 = "1qv8ybq11d6rszzi7336kbvkf5wjf9lw9yjxj1nrm0rdlnnd0fsw";
+  };
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-runner
+  ];
+
+  pythonImportsCheck = [ "dataclass_csv" ];
+
+  meta = with lib; {
+    description = "Map CSV data into dataclasses";
+    homepage = "https://github.com/dfurtado/dataclass-csv";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jyooru ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccbd8ed73d85..5fe34a92d092 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2016,6 +2016,8 @@ in {
 
   databricks-connect = callPackage ../development/python-modules/databricks-connect { };
 
+  dataclass-csv = callPackage ../development/python-modules/dataclass-csv { };
+
   dataclasses = callPackage ../development/python-modules/dataclasses { };
 
   dataclasses-json = callPackage ../development/python-modules/dataclasses-json { };
