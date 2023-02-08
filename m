From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.sqlcipher3: init at 0.5.0
Date: Wed, 08 Feb 2023 01:38:34 +0000
Message-ID: <215228.patch.7e169967e571@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/7e169967e571bbaa8aecd0782399fd85a2d6606b
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlcipher3/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlcipher3/default.nix

diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
new file mode 100644
index 000000000000..23016a8ac5d7
--- /dev/null
+++ b/pkgs/development/python-modules/sqlcipher3/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, sqlcipher }:
+
+buildPythonPackage rec {
+  pname = "sqlcipher3";
+  version = "0.5.0";
+
+  propagatedBuildInputs = [ sqlcipher ];
+
+  doCheck = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-+wa7UzaCWvIE6Obb/Ihema8UnFPr2P+HeDe1R4+iU+U=";
+  };
+
+  meta = with lib; {
+    description = "Python 3 bindings for SQLCipher";
+    homepage = "https://github.com/coleifer/sqlcipher3";
+    license = with licenses; [ zlib ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b07ba2aa53c0..ca58bf0c5b64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10972,6 +10972,8 @@ self: super: with self; {
 
   sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
 
+  sqlcipher3 = callPackage ../development/python-modules/sqlcipher3 { };
+
   sqlglot = callPackage ../development/python-modules/sqlglot { };
 
   sqlitedict = callPackage ../development/python-modules/sqlitedict { };
