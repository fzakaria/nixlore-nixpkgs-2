From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python-keystoneclient: init at 4.1.0
Date: Sat, 29 Aug 2020 17:39:12 +0000
Message-ID: <96624.patch.b97349afd968@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/b97349afd9683286f7690aa54b0d114e92b511c3
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-keystoneclient/default.nix         | 39 +++++++++++++++++++
 .../python-keystoneclient/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-keystoneclient/default.nix
 create mode 100644 pkgs/development/python-modules/python-keystoneclient/python-keystoneclient/default.nix

diff --git a/pkgs/development/python-modules/python-keystoneclient/default.nix b/pkgs/development/python-modules/python-keystoneclient/default.nix
new file mode 100644
index 000000000000..7128f40d645f
--- /dev/null
+++ b/pkgs/development/python-modules/python-keystoneclient/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, keystoneauth1
+, oslo-config
+, oslo-i18n
+, oslo-serialization
+, pbr
+}:
+let 
+  pyModuleDeps = [
+    keystoneauth1
+    oslo-config
+    oslo-i18n
+    oslo-serialization
+    pbr
+  ];
+in
+buildPythonPackage rec {
+  pname = "python-keystoneclient";
+  version = "4.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06yb75maw066d1zpgzcwjrz8xgf25fj8ncrxcwhdp92q2c19k6vv";
+  };
+  
+  propagatedBuildInputs = pyModuleDeps;
+  
+  # Needs internet connection
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Client Library for OpenStack Identity";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/python-keystoneclient/python-keystoneclient/default.nix b/pkgs/development/python-modules/python-keystoneclient/python-keystoneclient/default.nix
new file mode 100644
index 000000000000..7128f40d645f
--- /dev/null
+++ b/pkgs/development/python-modules/python-keystoneclient/python-keystoneclient/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, keystoneauth1
+, oslo-config
+, oslo-i18n
+, oslo-serialization
+, pbr
+}:
+let 
+  pyModuleDeps = [
+    keystoneauth1
+    oslo-config
+    oslo-i18n
+    oslo-serialization
+    pbr
+  ];
+in
+buildPythonPackage rec {
+  pname = "python-keystoneclient";
+  version = "4.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06yb75maw066d1zpgzcwjrz8xgf25fj8ncrxcwhdp92q2c19k6vv";
+  };
+  
+  propagatedBuildInputs = pyModuleDeps;
+  
+  # Needs internet connection
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Client Library for OpenStack Identity";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6ce5710f8ab..ac34ebe76e46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5624,6 +5624,8 @@ in {
 
   python_keyczar = callPackage ../development/python-modules/python_keyczar { };
 
+  python-keystoneclient = disabledIf (!pythonOlder "3.8") (callPackage ../development/python-modules/python-keystoneclient { });
+
   python-language-server = callPackage ../development/python-modules/python-language-server { };
 
   python-ldap-test = callPackage ../development/python-modules/python-ldap-test { };
