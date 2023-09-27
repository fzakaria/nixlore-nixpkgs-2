From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Sep 2023 00:17:21 +0000
Message-ID: <257530.patch.9201646f2ed5@nixpkgs.nixlore.dev>
In-Reply-To: <257530@nixpkgs.nixlore.dev>
References: <257530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257530/commits/9201646f2ed5a6387427a8bec04df821fef10495
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/qemu-project/python-qemu-qmp

`qemu.qmp` is a Python module developed by QEMU developers for structured access
to the QEMU monitor.
---
 .../python-modules/qemu-qmp/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/qemu-qmp/default.nix

diff --git a/pkgs/development/python-modules/qemu-qmp/default.nix b/pkgs/development/python-modules/qemu-qmp/default.nix
new file mode 100644
index 000000000000..248d9ac473f0
--- /dev/null
+++ b/pkgs/development/python-modules/qemu-qmp/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitLab
+, setuptools
+, setuptools-scm
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "qemu.qmp";
+  version = "0.0.3";
+  format = "pyproject";
+
+  src = fetchFromGitLab {
+    owner = "qemu-project";
+    repo = "python-qemu-qmp";
+    rev = "v${version}";
+    hash = "sha256-NOtBea81hv+swJyx8Mv2MIqoK4/K5vyMiN12hhDEpJY=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  pythonImportsCheck = [ "qemu.qmp" ];
+
+  meta = with lib; {
+    description = "An asyncio library for communicating with QEMU Monitor Protocol (“QMP”) servers";
+    homepage = "https://gitlab.com/qemu-project/python-qemu-qmp";
+    license = with licenses; [ gpl2Only lgpl2Only ];
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4503e9635765..73050cf5c8da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10989,6 +10989,8 @@ self: super: with self; {
 
   qds_sdk = callPackage ../development/python-modules/qds_sdk { };
 
+  qemu-qmp = callPackage ../development/python-modules/qemu-qmp { };
+
   qgrid = callPackage ../development/python-modules/qgrid { };
 
   qiling = callPackage ../development/python-modules/qiling { };
