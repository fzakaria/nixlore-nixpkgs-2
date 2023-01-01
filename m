From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.aiospamc: init at 0.9.0
Date: Sun, 01 Jan 2023 11:12:51 +0000
Message-ID: <208604.patch.c9a6fbdf04bf@nixpkgs.nixlore.dev>
In-Reply-To: <208604@nixpkgs.nixlore.dev>
References: <208604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208604/commits/c9a6fbdf04bfc87e8627ec767d57f7729588d7fb
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiospamc/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiospamc/default.nix

diff --git a/pkgs/development/python-modules/aiospamc/default.nix b/pkgs/development/python-modules/aiospamc/default.nix
new file mode 100644
index 000000000000..4bf4c562fce5
--- /dev/null
+++ b/pkgs/development/python-modules/aiospamc/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, certifi
+, loguru
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "aiospamc";
+  version = "0.9.0";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-MwAIUAM2AgQ9OiRCboOUI2dJf29mQcZRXtlBIhdshD8=";
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    loguru
+  ];
+
+  pythonImportsCheck = [
+    "aiospamc"
+  ];
+
+  meta = with lib; {
+    description = "Python asyncio-based library that implements the SPAMC/SPAMD client protocol used by SpamAssassin";
+    homepage = "https://aiospamc.readthedocs.io/";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf195fda325..5ef0dde18253 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -328,6 +328,8 @@ self: super: with self; {
 
   aiosmtplib = callPackage ../development/python-modules/aiosmtplib { };
 
+  aiospamc = callPackage ../development/python-modules/aiospamc { };
+
   aiosqlite = callPackage ../development/python-modules/aiosqlite { };
 
   aiosteamist = callPackage ../development/python-modules/aiosteamist { };
