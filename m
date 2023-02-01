From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] python310Packages.aiosomecomfort: init at 0.0.3
Date: Wed, 01 Feb 2023 23:23:43 +0000
Message-ID: <214070.patch.c459b2df128e@nixpkgs.nixlore.dev>
In-Reply-To: <214070@nixpkgs.nixlore.dev>
References: <214070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214070/commits/c459b2df128ecd5b3f9d06e5c5d1b5dc1c6184cc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosomecomfort/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosomecomfort/default.nix

diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
new file mode 100644
index 000000000000..104d404a6023
--- /dev/null
+++ b/pkgs/development/python-modules/aiosomecomfort/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, aiohttp
+, prettytable
+, mock
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "aiosomecomfort";
+  version = "0.0.3";
+
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "mkmer";
+    repo = "AIOSomecomfort";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Qw0KR934GS7AuT3nRYaunypt091fZLRioVbNOp9JesY=";
+  };
+
+  postPatch = ''
+    # https://github.com/mkmer/AIOSomecomfort/issues/1
+    mv aiosomecomfort AIOSomecomfort
+  '';
+
+  propagatedBuildInputs = [
+    aiohttp
+    prettytable
+  ];
+
+  checkInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  # SyntaxError in test.py
+  doCheck = false;
+
+  meta = {
+    description = "AsyicIO client for US models of Honeywell Thermostats";
+    homepage = "https://github.com/mkmer/AIOSomecomfort";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf928224d543..8c8469205280 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -334,6 +334,8 @@ self: super: with self; {
 
   aiosmtplib = callPackage ../development/python-modules/aiosmtplib { };
 
+  aiosomecomfort = callPackage ../development/python-modules/aiosomecomfort { };
+
   aiosqlite = callPackage ../development/python-modules/aiosqlite { };
 
   aiosteamist = callPackage ../development/python-modules/aiosteamist { };
