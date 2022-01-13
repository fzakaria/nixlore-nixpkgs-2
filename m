From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.py3nvml: init at 0.2.6
Date: Thu, 13 Jan 2022 13:44:14 +0000
Message-ID: <154886.patch.dd3bf3cb7bff@nixpkgs.nixlore.dev>
In-Reply-To: <154886@nixpkgs.nixlore.dev>
References: <154886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154886/commits/dd3bf3cb7bffd206d6bd29a3649b87094a1a090b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py3nvml/default.nix        | 44 +++++++++++++++++++
 .../py3nvml/fix_shared_object_paths.patch     | 26 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/py3nvml/default.nix
 create mode 100644 pkgs/development/python-modules/py3nvml/fix_shared_object_paths.patch

diff --git a/pkgs/development/python-modules/py3nvml/default.nix b/pkgs/development/python-modules/py3nvml/default.nix
new file mode 100644
index 000000000000..202a91032a37
--- /dev/null
+++ b/pkgs/development/python-modules/py3nvml/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, nvidia_x11
+, pytestCheckHook
+, pythonOlder
+, substituteAll
+, xmltodict
+}:
+
+buildPythonPackage rec {
+  pname = "py3nvml";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "fbcotter";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-k6ErpDpXg6eKSMLDHVgfl7M25nhERLX+w4ney371EGs=";
+  };
+
+  disabled = pythonOlder "3.5";
+
+  patches = [
+    (substituteAll {
+      src = ./fix_shared_object_paths.patch;
+      inherit nvidia_x11;
+    })
+  ];
+
+  buildInputs = [ xmltodict ];
+
+  checkInputs = [ pytestCheckHook numpy ];
+
+  pythonImportsCheck = [ "py3nvml" ];
+
+  meta = with lib; {
+    description = "Python 3 compatible bindings to the NVIDIA Management Library";
+    homepage = "https://github.com/fbcotter/py3nvml";
+    maintainers = with maintainers; [ rhoriguchi ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/py3nvml/fix_shared_object_paths.patch b/pkgs/development/python-modules/py3nvml/fix_shared_object_paths.patch
new file mode 100644
index 000000000000..ccfcee51536a
--- /dev/null
+++ b/pkgs/development/python-modules/py3nvml/fix_shared_object_paths.patch
@@ -0,0 +1,26 @@
+diff --git a/py3nvml/py3nvml.py b/py3nvml/py3nvml.py
+index 56b1fd0..2b97191 100644
+--- a/py3nvml/py3nvml.py
++++ b/py3nvml/py3nvml.py
+@@ -1128,7 +1128,7 @@ def _LoadNvmlLibrary():
+                             nvmlLib = CDLL(nvmlPath)
+                     else:
+                         # assume linux
+-                        nvmlLib = CDLL("libnvidia-ml.so.1")
++                        nvmlLib = CDLL("@nvidia_x11@/lib/libnvidia-ml.so.1")
+                 except OSError as ose:
+                     _nvmlCheckReturn(NVML_ERROR_LIBRARY_NOT_FOUND)
+                 if (nvmlLib == None):
+diff --git a/tests/out.py b/tests/out.py
+index 70eea98..8338ef4 100644
+--- a/tests/out.py
++++ b/tests/out.py
+@@ -1121,7 +1121,7 @@ def _LoadNvmlLibrary():
+                         nvmlLib = CDLL(os.path.join(os.getenv("ProgramFiles", "C:/Program Files"), "NVIDIA Corporation/NVSMI/nvml.dll"))
+                     else:
+                         # assume linux
+-                        nvmlLib = CDLL("libnvidia-ml.so.1")
++                        nvmlLib = CDLL("@nvidia_x11@/lib/libnvidia-ml.so.1")
+                 except OSError as ose:
+                     _nvmlCheckReturn(NVML_ERROR_LIBRARY_NOT_FOUND)
+                 if (nvmlLib == None):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24a0dcb52fc3..a8ea68640d14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6411,6 +6411,8 @@ in {
 
   py3exiv2 = callPackage ../development/python-modules/py3exiv2 { };
 
+  py3nvml = callPackage ../development/python-modules/py3nvml { inherit (pkgs.linuxPackages) nvidia_x11; };
+
   py3status = callPackage ../development/python-modules/py3status { };
 
   py3to2 = callPackage ../development/python-modules/3to2 { };
