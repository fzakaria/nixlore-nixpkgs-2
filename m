From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.virt-backup: init 0.5.4
Date: Tue, 10 May 2022 23:27:56 +0000
Message-ID: <172414.patch.2cfb998c1c1a@nixpkgs.nixlore.dev>
In-Reply-To: <172414@nixpkgs.nixlore.dev>
References: <172414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172414/commits/2cfb998c1c1ab9b808407db181471fae847ba251
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/virt-backup/default.nix    | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/virt-backup/default.nix

diff --git a/pkgs/development/python-modules/virt-backup/default.nix b/pkgs/development/python-modules/virt-backup/default.nix
new file mode 100644
index 000000000000..183133ad8177
--- /dev/null
+++ b/pkgs/development/python-modules/virt-backup/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, appdirs
+, arrow
+, buildPythonPackage
+, deepdiff
+, fetchFromGitHub
+, fetchpatch
+, libvirt
+, lxml
+, packaging
+, pytest-mock
+, pytestCheckHook
+, pythonOlder
+, pyyaml
+, zstandard
+}:
+
+buildPythonPackage rec {
+  pname = "virt-backup";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "aruhier";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-YZQi0OLyZa4pD4aLCkoHVW7s+bWMD/9tMPwChL0+U8U=";
+  };
+
+  disabled = pythonOlder "3.5";
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pytest-cov", ' "" \
+      --replace "'pytest-runner', " ""
+  '';
+
+  checkInputs = [
+    deepdiff
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  propagatedBuildInputs = [
+    appdirs
+    arrow
+    libvirt
+    lxml
+    packaging
+    pyyaml
+    zstandard
+  ];
+
+  pythonImportsCheck = [ "virt_backup" ];
+
+  disabledTestPaths = [
+    "tests/test_unsupported.py"
+  ];
+
+  meta = with lib; {
+    description = "Do external backup of your KVM guests, managed by libvirt, using the BlockCommit feature";
+    homepage = "https://github.com/aruhier/virt-backup";
+    maintainers = with maintainers; [ rhoriguchi ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3fd57e228deb..eea385fa08be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10776,6 +10776,8 @@ in {
 
   vine = callPackage ../development/python-modules/vine { };
 
+  virt-backup = callPackage ../development/python-modules/virt-backup { };
+
   virtkey = callPackage ../development/python-modules/virtkey { };
 
   virtual-display = callPackage ../development/python-modules/virtual-display { };
