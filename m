From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pythonPackages.orgparse init at 0.3.2
Date: Wed, 08 Feb 2023 01:38:33 +0000
Message-ID: <215228.patch.adcbd2a90f38@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/adcbd2a90f38b5c2e17fcf2c4b46a4b895390f26
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orgparse/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/orgparse/default.nix

diff --git a/pkgs/development/python-modules/orgparse/default.nix b/pkgs/development/python-modules/orgparse/default.nix
new file mode 100644
index 000000000000..b13b7f836585
--- /dev/null
+++ b/pkgs/development/python-modules/orgparse/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage, fetchPypi, lib, setuptools-scm, pytest }:
+
+buildPythonPackage rec {
+  pname = "orgparse";
+  version = "0.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-RRBQ55rLelHGXcmbkJXq5NUL1ZhUE1T552PLTL31mlU=";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  nativeCheckInputs = [ pytest ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://orgparse.readthedocs.org/";
+    license = with licenses; [ bsd2 ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cdd675dd7d4..b07ba2aa53c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6738,6 +6738,8 @@ self: super: with self; {
 
   orderedset = callPackage ../development/python-modules/orderedset { };
 
+  orgparse = callPackage ../development/python-modules/orgparse { };
+
   orjson = callPackage ../development/python-modules/orjson { };
 
   orm = callPackage ../development/python-modules/orm { };
