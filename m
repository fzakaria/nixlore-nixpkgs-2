From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyocclient: init at 0.6
Date: Thu, 09 Jun 2022 14:12:46 +0000
Message-ID: <177038.patch.3a98ddbaaff2@nixpkgs.nixlore.dev>
In-Reply-To: <177038@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038/commits/3a98ddbaaff2c426f3b37593e44ade3fda25a8a4
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyocclient/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyocclient/default.nix

diff --git a/pkgs/development/python-modules/pyocclient/default.nix b/pkgs/development/python-modules/pyocclient/default.nix
new file mode 100644
index 000000000000..df9787bbd838
--- /dev/null
+++ b/pkgs/development/python-modules/pyocclient/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dash
+, requests
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "pyocclient";
+  version = "0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oz3cu9LsItm8fXa3Hdd4lsVXIhFT0UKHWXgLX7j+j6M=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    six
+  ];
+
+  # Tests need a running owncloud instance, would need a nixos integration test
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "owncloud"
+  ];
+
+  meta = with lib; {
+    description = "Connect to an ownCloud instance";
+    longDescription = ''
+      This pure python library makes it possible to connect to an ownCloud instance and perform file, share and attribute operations.
+    '';
+    homepage = "https://github.com/owncloud/pyocclient/";
+    changelog = "https://github.com/owncloud/pyocclient/blob/v${version}/docs/source/CHANGES.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ neosimsim turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19677ea3c3bb..065e51b6a733 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7937,6 +7937,8 @@ self: super: with self; {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
+  pyocclient = callPackage ../development/python-modules/pyocclient { };
+
   pyorthanc = callPackage ../development/python-modules/pyorthanc { };
 
   pyoutbreaksnearme = callPackage ../development/python-modules/pyoutbreaksnearme { };
