From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.syrupy: init at 3.0.6
Date: Thu, 29 Dec 2022 13:35:20 +0000
Message-ID: <208232.patch.51dd1f3ed5a6@nixpkgs.nixlore.dev>
In-Reply-To: <208232@nixpkgs.nixlore.dev>
References: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232/commits/51dd1f3ed5a61a770718d5f5a479d61bf9b75752
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syrupy/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/syrupy/default.nix

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
new file mode 100644
index 000000000000..c3430a2d6f90
--- /dev/null
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, pytest
+, colored
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "syrupy";
+  version = "3.0.6";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "tophat";
+    repo = "syrupy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8DdPgah1cWVY9YZT78otlAv7X00iwxfi+Fkn3OmLgeM=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    colored
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/tophat/syrupy/releases/tag/v${version}";
+    description = "Pytest Snapshot Test Utility";
+    homepage = "https://github.com/tophat/syrupy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2efbb0de3bf..d05eba3a8407 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11007,6 +11007,8 @@ self: super: with self; {
 
   sysv_ipc = callPackage ../development/python-modules/sysv_ipc { };
 
+  syrupy = callPackage ../development/python-modules/syrupy { };
+
   tableaudocumentapi = callPackage ../development/python-modules/tableaudocumentapi { };
 
   tables = callPackage ../development/python-modules/tables { };
