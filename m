From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.certipy-ad: make it usable as module
Date: Wed, 31 May 2023 06:06:04 +0000
Message-ID: <235135.patch.f5dc7d877be2@nixpkgs.nixlore.dev>
In-Reply-To: <235135@nixpkgs.nixlore.dev>
References: <235135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235135/commits/f5dc7d877be26678a4cae381f7ba7e496e6d9bdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certipy-ad/default.nix     | 62 +++++++++++++++++++
 pkgs/tools/security/certipy/default.nix       | 49 ---------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 65 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/python-modules/certipy-ad/default.nix
 delete mode 100644 pkgs/tools/security/certipy/default.nix

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
new file mode 100644
index 000000000000..3f97d996bdfb
--- /dev/null
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, asn1crypto
+, buildPythonPackage
+, dnspython
+, dsinternals
+, fetchFromGitHub
+, impacket
+, ldap3
+, pyasn1
+, pycryptodome
+, pyopenssl
+, pythonOlder
+, requests_ntlm
+}:
+
+buildPythonPackage rec {
+  pname = "certipy-ad";
+  version = "4.4.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "ly4k";
+    repo = "Certipy";
+    rev = "refs/tags/${version}";
+    hash = "sha256-llLGr9IpuXQYIN2WaOkvfE2dAZb3PMVlNmketUpuyDI=";
+  };
+
+  postPatch = ''
+    # pin does not apply because our ldap3 contains a patch to fix pyasn1 compability
+    substituteInPlace setup.py \
+      --replace "pyasn1==0.4.8" "pyasn1"
+  '';
+
+  propagatedBuildInputs = [
+    asn1crypto
+    dnspython
+    dsinternals
+    impacket
+    pyopenssl
+    ldap3
+    pyasn1
+    pycryptodome
+    requests_ntlm
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "certipy"
+  ];
+
+  meta = with lib; {
+    description = "Library and CLI tool to enumerate and abuse misconfigurations in Active Directory Certificate Services";
+    homepage = "https://github.com/ly4k/Certipy";
+    changelog = "https://github.com/ly4k/Certipy/releases/tag/${version}";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/tools/security/certipy/default.nix b/pkgs/tools/security/certipy/default.nix
deleted file mode 100644
index f369e97a5640..000000000000
--- a/pkgs/tools/security/certipy/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "certipy";
-  version = "4.4.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ly4k";
-    repo = "Certipy";
-    rev = "refs/tags/${version}";
-    hash = "sha256-llLGr9IpuXQYIN2WaOkvfE2dAZb3PMVlNmketUpuyDI=";
-  };
-
-  postPatch = ''
-    # pin does not apply because our ldap3 contains a patch to fix pyasn1 compability
-    substituteInPlace setup.py \
-      --replace "pyasn1==0.4.8" "pyasn1"
-  '';
-
-  propagatedBuildInputs = with python3.pkgs; [
-    asn1crypto
-    dnspython
-    dsinternals
-    impacket
-    ldap3
-    pyasn1
-    pycryptodome
-    requests_ntlm
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "certipy"
-  ];
-
-  meta = with lib; {
-    description = "Tool to enumerate and abuse misconfigurations in Active Directory Certificate Services";
-    homepage = "https://github.com/ly4k/Certipy";
-    changelog = "https://github.com/ly4k/Certipy/releases/tag/${version}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b03392cf33e..c5bb96305ad9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3181,7 +3181,7 @@ with pkgs;
 
   certigo = callPackage ../tools/admin/certigo { };
 
-  certipy = callPackage ../tools/security/certipy { };
+  certipy = with python3Packages; toPythonApplication certipy-ad;
 
   catcli = python3Packages.callPackage ../tools/filesystems/catcli { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d9722e67e3b..e096a5c00393 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1705,6 +1705,8 @@ self: super: with self; {
 
   certipy = callPackage ../development/python-modules/certipy { };
 
+  certipy-ad = callPackage ../development/python-modules/certipy-ad { };
+
   certomancer = callPackage ../development/python-modules/certomancer { };
 
   certvalidator = callPackage ../development/python-modules/certvalidator { };
