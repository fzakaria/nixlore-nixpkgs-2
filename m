From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.keyrings-passwordstore: init at 0.1.0
Date: Fri, 06 Jan 2023 17:20:46 +0000
Message-ID: <209344.patch.b3d2ebf21811@nixpkgs.nixlore.dev>
In-Reply-To: <209344@nixpkgs.nixlore.dev>
References: <209344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209344/commits/b3d2ebf21811f04ba60cf6f4b35f165a6881fb94
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 148cf58797867c172cefd84a6543344cad0e4400)
---
 .../keyrings-passwordstore/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/keyrings-passwordstore/default.nix

diff --git a/pkgs/development/python-modules/keyrings-passwordstore/default.nix b/pkgs/development/python-modules/keyrings-passwordstore/default.nix
new file mode 100644
index 000000000000..1fee44c15af0
--- /dev/null
+++ b/pkgs/development/python-modules/keyrings-passwordstore/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+
+, keyring
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "keyrings.passwordstore";
+  version = "0.1.0";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-pylZw45FUtLHzUV4cDyl/nT8tCZwNj4Jf41MMlyskoU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  checkInputs = [
+    keyring
+  ];
+
+  pythonImportsCheck = [
+    "keyrings.passwordstore.backend"
+  ];
+
+  meta = {
+    license = lib.licenses.mit;
+    description = "Keyring backend for password-store";
+    homepage = "https://github.com/stv0g/keyrings.passwordstore";
+    maintainers = [ lib.maintainers.shlevy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 617e9d0d8cff..1eaf97ddf633 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4994,6 +4994,8 @@ self: super: with self; {
 
   keystone-engine = callPackage ../development/python-modules/keystone-engine { };
 
+  keyrings-passwordstore = callPackage ../development/python-modules/keyrings-passwordstore { };
+
   keystoneauth1 = callPackage ../development/python-modules/keystoneauth1 { };
 
   keyutils = callPackage ../development/python-modules/keyutils {
