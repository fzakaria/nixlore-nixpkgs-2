From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pyocclient: init at 0.6
Date: Fri, 10 Jun 2022 15:05:15 +0000
Message-ID: <177189.patch.d28714766d1a@nixpkgs.nixlore.dev>
In-Reply-To: <177189@nixpkgs.nixlore.dev>
References: <177189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177189/commits/d28714766d1aff351faac1cc7e86ae5022631e36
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
index 000000000000..974d7861a61d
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
+  buildInputs = [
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
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oz3cu9LsItm8fXa3Hdd4lsVXIhFT0UKHWXgLX7j+j6M=";
+  };
+
+  meta = with lib; {
+    description = "Connect to an ownCloud instance";
+    longDescription = ''
+      This pure python library makes it possible to connect to an ownCloud instance and perform file, share and attribute operations.
+    '';
+    homepage = "https://github.com/owncloud/pyocclient/";
+    changelog = "https://raw.githubusercontent.com/owncloud/pyocclient/master/docs/source/CHANGES.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ neosimsim turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88033395f942..a9c590aec916 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6586,6 +6586,8 @@ in {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
+  pyocclient = callPackage ../development/python-modules/pyocclient { };
+
   pyoverkiz = callPackage ../development/python-modules/pyoverkiz { };
 
   pyownet = callPackage ../development/python-modules/pyownet { };
