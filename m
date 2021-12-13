From: "Jimmy Brisson" <theotherjimmy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyocd-pemicro: init at 1.0.6
Date: Mon, 13 Dec 2021 18:49:56 +0000
Message-ID: <150586.patch.888b302986de@nixpkgs.nixlore.dev>
In-Reply-To: <150586@nixpkgs.nixlore.dev>
References: <150586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150586/commits/888b302986dec2aa0951f76def912dc2300dd50f
X-GitHub-Login: theotherjimmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyocd-pemicro/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyocd-pemicro/default.nix

diff --git a/pkgs/development/python-modules/pyocd-pemicro/default.nix b/pkgs/development/python-modules/pyocd-pemicro/default.nix
new file mode 100644
index 000000000000..d1c313af250b
--- /dev/null
+++ b/pkgs/development/python-modules/pyocd-pemicro/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pypemicro
+, setuptools
+, setuptools-scm
+, setuptools-scm-git-archive
+}:
+buildPythonPackage rec {
+  version = "1.0.6";
+  pname = "pyocd-pemicro";
+  doCheck = false;
+  src = fetchFromGitHub {
+    owner = "pyocd";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-i/uLE+MYGNKa3V3FudMLYMfBK9r41tu5FvzwFoa1Oag=";
+  };
+  buildInputs = [
+    setuptools
+    setuptools-scm
+    setuptools-scm-git-archive
+  ];
+  propagatedBuildInputs = [
+    pypemicro
+  ];
+  meta = {
+    description = "PEMicro probe plugin for pyOCD";
+    longDescription = ''
+      The simple PyOCD debug probe plugin for PEMicro debug probes -
+      Multilink/FX, Cyclone/FX. The purpose of this plugin is keep separately
+      this support because is using PyPemicro package which is designed for
+      Python 3.x without backward compatibility for Python2.x. The PyOCD use
+      this support only with Python 3.x and higher, for Python 2.x the PeMicro
+      won't be supported.
+    '';
+    homepage = "https://github.com/pyocd/pyocd-pemicro";
+    license = [ lib.licenses.bsd3 ];
+    maintainers = [ lib.maintainers.theotherjimmy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5960ce5b0329..09bdb2d3b951 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5873,6 +5873,8 @@ in {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
+  pyocd-pemicro = callPackage ../development/python-modules/pyocd-pemicro { };
+
   pypemicro = callPackage ../development/python-modules/pypemicro { };
 
   pypoint = callPackage ../development/python-modules/pypoint { };
